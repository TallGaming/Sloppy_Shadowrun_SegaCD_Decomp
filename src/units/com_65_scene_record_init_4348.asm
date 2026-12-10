; Shadowrun Sega CD -- COM_65.P scene-record initialization at +0x4348
;
; Canonical [0x4348,0x43AC), 100 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x245A, +0x8AA6, +0xA4F0 enter this routine. Its layout
; and record-slot state match the maintained COM_30 scene-record path.
; It copies descriptor fields and calls existing record helpers.
; Record and helper bounds and runtime behavior remain unproven.

        org     $00ff4348

record_slot_table              equ     $00ffc200
record_position_state          equ     $00ffa6bc
preserved_record_helper        equ     $00ff4eac
prepare_record_fields          equ     $00ff4fca
finish_record_fields           equ     $00ff4ff4

com_65_scene_record_init_4348:
        ; Copy the descriptor into the scene record.
        move.b    (a2)+,$8(a0)
        clr.w     d0
        move.b    $4(a2),d0
        mulu.w    #$40,d0
        andi.l    #$ffff,d0
        lea.l     record_slot_table.l,a3
        adda.l    d0,a3
        move.w    #$39,d0
        movea.l   a0,a4
        adda.l    #$40,a4
com_65_scene_record_init_4348_copy_slot_word:
        ; Copy the next slot word.
        move.b    (a3)+,(a4)+
        dbra      d0,com_65_scene_record_init_4348_copy_slot_word
        move.b    $1(a2),$41(a0)
        move.b    $2(a2),$42(a0)
        move.b    $3(a2),$43(a0)
        move.b    $6(a2),$46(a0)
        ; Call the preserved and existing record helpers.
        bsr.w     preserved_record_helper
        bsr.w     prepare_record_fields
        bsr.w     finish_record_fields
        cmpi.b    #$2,$44(a0)
        bne.b     com_65_scene_record_init_4348_done
        move.b    $75(a0),record_position_state.l
com_65_scene_record_init_4348_done:
        rts

com_65_scene_record_init_4348_end:
        ifne    com_65_scene_record_init_4348_end-$00ff43ac
        fail    "com_65_scene_record_init_4348 size changed"
        endif
