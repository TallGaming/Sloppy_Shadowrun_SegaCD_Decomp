; Shadowrun Sega CD -- prepare target record tile com23 6d20.
;
; Reference COM_23.P [0x6D20,0x6D50), 48 bytes in
; 2 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ff6d20

target_record                  equ     $00ffc3c0
target_tile_resource_base      equ     $0020a400
target_tile_length_table       equ     $00ff8848
preserved_frame_transfer       equ     $00ff344c

prepare_target_record_tile_com23_6d20:
        ; Select the target-record tile and pass it to the preserved helper.
        movea.l target_record.l,a1
        clr.w   d1
        move.b  $3d(a1),d1
        move.w  #$5800,d0
        move.w  d1,d2
        mulu.w  #$280,d1
        addi.l  #target_tile_resource_base,d1
        movea.l d1,a1
        lea.l   target_tile_length_table.l,a2
        clr.w   d1
        move.b  (a2,d2.w),d1
        lsl.w   #6,d1
        bra.w   preserved_frame_transfer

prepare_target_record_tile_com23_6d20_end:
        ifne    prepare_target_record_tile_com23_6d20_end-$00ff6d50
        fail    "prepare_target_record_tile_com23_6d20 size changed"
        endif
