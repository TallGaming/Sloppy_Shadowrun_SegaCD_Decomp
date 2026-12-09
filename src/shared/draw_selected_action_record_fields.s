; Draw selected record fields using the existing display helpers.
; COM_42.P [0x7DE2,0x7E6A); 136 bytes in 6 overlays.
; The selected record pointer is at $FFC4B4. The routine passes record
; bytes +$52 and +$53, followed by nine bytes at +$54, to separate
; display helpers at successive destinations. It sets A0+$14 to $8200.
; The action dispatcher also uses the selected record. Record and display
; bounds and helper effects are not established.

        org     $00ff7de2

selected_action_record       equ     $00ffc4b4
display_first_field          equ     $00ff7e6a
display_second_field         equ     $00ff7e76
display_first_field_group    equ     $00ff7e82
display_second_field_group   equ     $00ff7e8e
display_last_field           equ     $00ff7e98

draw_selected_action_record_fields:
        ; Pass the two leading record bytes to their display helpers.
        move.w    #$8200,$14(a0)
        movea.l   selected_action_record.l,a2
        clr.w     d0
        move.b    $52(a2),d0
        move.w    #$e1a6,d5
        bsr.w     display_first_field
        clr.w     d0
        move.b    $53(a2),d0
        move.w    #$e2a6,d5
        bsr.w     display_second_field
        move.w    #$e3a6,d5
        adda.l    #$54,a2
        move.w    #$3,d6
draw_selected_action_record_fields_first_field_group:
        ; Display four bytes from the first group.
        movem.l   d5-d6,-(a7)
        clr.w     d0
        move.b    (a2)+,d0
        bsr.w     display_first_field_group
        movem.l   (a7)+,d5-d6
        addi.w    #$100,d5
        dbra      d6,draw_selected_action_record_fields_first_field_group
        move.w    #$3,d6
draw_selected_action_record_fields_second_field_group:
        ; Display four bytes from the second group.
        movem.l   d5-d6,-(a7)
        clr.w     d0
        move.b    (a2)+,d0
        bsr.w     display_second_field_group
        movem.l   (a7)+,d5-d6
        addi.w    #$100,d5
        dbra      d6,draw_selected_action_record_fields_second_field_group
        move.w    #$0,d6
draw_selected_action_record_fields_last_field_group:
        ; Display the final byte.
        movem.l   d5-d6,-(a7)
        clr.w     d0
        move.b    (a2)+,d0
        bsr.w     display_last_field
        movem.l   (a7)+,d5-d6
        addi.w    #$100,d5
        dbra      d6,draw_selected_action_record_fields_last_field_group
        rts

draw_selected_action_record_fields_end:
        ifne    draw_selected_action_record_fields_end-draw_selected_action_record_fields-$88
        fail    "draw_selected_action_record_fields size changed"
        endif
