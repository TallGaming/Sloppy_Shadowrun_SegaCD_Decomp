; Shadowrun Sega CD -- SRUN_A.P active asset-entry builder at +0xA522
;
; Canonical [0xA522,0xA5AE), runtime $00FFA522-$00FFA5AE. The caller at
; +0x67B8 indexes the overlay table at +0x6818 with $FFBD22 and supplies its
; word in D2. The local wrapper at +0xA512 supplies $FFCDB8 in D2 and then
; calls the related +0xA69E lookup. This routine copies two overlay fields,
; scans the eight low bits of D2, queues one transfer of the selected length
; (the field value multiplied by $40) for each set bit from the private asset
; base $00204400, and writes the corresponding
; entry index into the compact list at $FFCDE2 followed by an $FF sentinel.
; It stores the resulting count in A0+$42/$FFCECA and updates the adjacent
; compact-list metadata. The values and asset contents remain unnamed. These
; callers, the private asset path and the compact-list consumer support
; inferred game-specific ownership. Runtime behavior is unobserved; the
; transfer helper remains outside this source.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ffa522

asset_transfer_queue    equ     $00ff3536
asset_source_base       equ     $00204400
transfer_block_size     equ     $0040
compact_entry_list      equ     $00ffcde2
entry_source_field      equ     $00ffc35c
entry_length_field      equ     $00ffc35e
entry_count_global      equ     $00ffceca
entry_list_offset       equ     $00ffcd8e
entry_list_length       equ     $00ffcd90
entry_table_offset      equ     $00ffa9d0
entry_selected_index    equ     $00ffcd94
entry_count_byte        equ     $00ffcd96
entry_stride_byte       equ     $00ffcd97
entry_transfer_marker   equ     $00ffcd98

srun_a_active_asset_entry_builder_a522:
        move.w  entry_source_field.l,entry_list_offset.l
        move.w  entry_length_field.l,entry_list_length.l
        lea.l   asset_source_base,a1
        move.w  #$9000,d0
        move.w  entry_list_offset.l,d1
        lsl.w   #$06,d1
        move.w  d1,d6
        lsl.w   #$01,d6
        lea.l   compact_entry_list.l,a3
        move.w  #$0007,d4
        clr.w   d5

srun_a_active_asset_entry_builder_loop:
        lsr.w   #$01,d2
        bcc.s   srun_a_active_asset_entry_builder_skip_transfer
        bsr.w   asset_transfer_queue
        move.b  #$07,d3
        sub.b   d4,d3
        move.b  d3,(a3)+
        add.w   d6,d0
        addq.w  #$01,d5

srun_a_active_asset_entry_builder_skip_transfer:
        adda.w  d6,a1
        dbra    d4,srun_a_active_asset_entry_builder_loop
        move.b  #$ff,(a3)
        move.w  d5,$42(a0)
        move.w  d5,entry_count_global.l
        move.w  entry_list_offset.l,d0
        lsl.w   #$01,d0
        move.b  d0,entry_count_byte.l
        lsl.w   #$01,d5
        move.b  d5,entry_stride_byte.l
        lea.l   entry_table_offset.l,a2
        move.w  (a2,d5.w),entry_selected_index.l
        move.w  #$e480,entry_transfer_marker.l
        rts

srun_a_active_asset_entry_builder_a522_end:
        ifne    srun_a_active_asset_entry_builder_a522_end-$00ffa5ae
        fail    "SRUN_A active asset-entry builder size/layout changed"
        endif
