; Initialize a scene record for COM_30.
; COM_30.P [0x4348,0x43AC); 100 bytes in 2 game images.
; Copy descriptor fields into the scene record and call existing record
; helpers, including the preserved helper at +$4EAC. The routine uses
; record position and type fields. Descriptor and record bounds remain
; unproven.

        org     $00ff4348

record_slot_table              equ     $00ffc200
record_position_state          equ     $00ffa740
preserved_record_helper        equ     $00ff4eac
prepare_record_fields          equ     $00ff4fca
finish_record_fields           equ     $00ff4ff4

initialize_scene_record_com30:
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
initialize_scene_record_com30_copy_slot_word:
        ; Copy the next slot word.
        move.b    (a3)+,(a4)+
        dbra      d0,initialize_scene_record_com30_copy_slot_word
        move.b    $1(a2),$41(a0)
        move.b    $2(a2),$42(a0)
        move.b    $3(a2),$43(a0)
        move.b    $6(a2),$46(a0)
        ; Call the preserved and existing record helpers.
        bsr.w     preserved_record_helper
        bsr.w     prepare_record_fields
        bsr.w     finish_record_fields
        cmpi.b    #$2,$44(a0)
        bne.b     initialize_scene_record_com30_done
        move.b    $75(a0),record_position_state.l
initialize_scene_record_com30_done:
        rts

initialize_scene_record_com30_end:
        ifne    initialize_scene_record_com30_end-initialize_scene_record_com30-$64
        fail    "initialize_scene_record_com30 size changed"
        endif
