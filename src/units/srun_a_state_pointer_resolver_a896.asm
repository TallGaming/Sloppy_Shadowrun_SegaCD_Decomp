; Shadowrun Sega CD -- SRUN_A state-pointer resolver at +0xA896
;
; Canonical [0xA896,0xA990), runtime $00FFA896-$00FFA990. The routine reads
; the local selector at $FFBFE6 and subindex at $FFBFE8. Selector values zero
; and one select separate local word tables; values two and above use the
; indexed tables at +0xCEDC and +0xBEA6. Each path resolves a word offset to
; a $00210000-based pointer and stores it at $FFC40C. Selector value two also
; calls preserved helper +0x4D6E and, when $FFC006 is set, clears that flag
; and calls preserved code at +0x21D6 with the local state index at $FFBD34.
; This index is also consumed by the neighboring matched +0xA816 state-field
; transfer. The private selector, table paths and state block support inferred
; game-specific ownership. A bounded CFG walk and literal absolute-address
; scan recovered no direct incoming reference to this gap candidate, so
; indirect/runtime reachability remains unobserved. No table or mode meanings
; are assigned; helper bodies remain outside this source.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ffa896

state_selector          equ     $00ffbfe6
state_subindex          equ     $00ffbfe8
state_record_index      equ     $00ffbd34
mode_zero_pointer_table equ     $00ffcf3c
mode_one_pointer_table  equ     $00ffcf40
mode_zero_index_table   equ     $00ffbda6
mode_one_index_table    equ     $00ffbe26
indexed_offset_table    equ     $00ffcedc
indexed_record_table    equ     $00ffbea6
resolved_pointer        equ     $00ffc40c
mode_two_helper         equ     $00ff4d6e
mode_two_callback       equ     $00ff21d6
mode_two_flag           equ     $00ffc006

srun_a_state_pointer_resolver_a896:
        move.w  state_selector.l,d0
        beq.w   srun_a_state_pointer_resolver_mode_zero
        cmpi.w  #$0001,d0
        beq.w   srun_a_state_pointer_resolver_mode_one

        subq.w  #$0002,d0
        movem.l d0,-(sp)
        lsl.w   #$05,d0
        move.w  state_subindex.l,d1
        lsl.w   #$01,d1
        add.w   d0,d1
        lea     indexed_offset_table.l,a1
        move.w  (a1,d1.w),d2
        andi.l  #$0000ffff,d2
        addi.l  #$00210000,d2
        movea.l d2,a1
        movem.l (sp)+,d0

        lsl.w   #$04,d0
        move.w  state_subindex.l,d1
        add.w   d1,d0
        lea     indexed_record_table.l,a2
        clr.w   d1
        move.b  (a2,d0.w),d1
        lsl.w   #$01,d1
        move.w  (a1,d1.w),d0
        andi.l  #$0000ffff,d0
        addi.l  #$00210000,d0
        move.l  d0,resolved_pointer.l

        cmpi.w  #$0002,state_selector.l
        bne.s   srun_a_state_pointer_resolver_done
        bsr.w   mode_two_helper
        tst.b   mode_two_flag.l
        beq.s   srun_a_state_pointer_resolver_done
        clr.b   mode_two_flag.l
        move.w  state_record_index.l,d0
        jsr     mode_two_callback.l

srun_a_state_pointer_resolver_done:
        rts

srun_a_state_pointer_resolver_mode_zero:
        movea.l $00ffcf3c.l,a1
        lea     mode_zero_index_table.l,a2
        bra.s   srun_a_state_pointer_resolver_common

srun_a_state_pointer_resolver_mode_one:
        movea.l mode_one_pointer_table.l,a1
        lea     mode_one_index_table.l,a2

srun_a_state_pointer_resolver_common:
        move.w  state_subindex.l,d0
        lsl.w   #$01,d0
        move.w  (a1,d0.w),d0
        andi.l  #$0000ffff,d0
        addi.l  #$00210000,d0
        movea.l d0,a1
        move.w  state_record_index.l,d1
        lsl.w   #$03,d1
        add.w   state_subindex.l,d1
        clr.w   d0
        move.b  (a2,d1.w),d0
        lsl.w   #$01,d0
        move.w  (a1,d0.w),d0
        andi.l  #$0000ffff,d0
        addi.l  #$00210000,d0
        move.l  d0,resolved_pointer.l
        rts

srun_a_state_pointer_resolver_a896_end:
        ifne    srun_a_state_pointer_resolver_a896_end-$00ffa990
        fail    "SRUN_A state-pointer resolver size/layout changed"
        endif
