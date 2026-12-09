; Draw selected-record attributes for COM_23 and COM_24.
; COM_23.P [0x79CC,0x7A54); 136 bytes in 2 overlays.
; Read the selected record at $FFC3B4. Pass bytes +$52/+$53 to their
; display helpers, then pass the following nine bytes to three groups
; of existing helpers at successive display destinations. The matched
; record-details routine uses the same selected record. Record bounds
; and helper effects remain unproven.

        org     $00ff79cc

selected_record                equ     $00ffc3b4
draw_first_record_attribute    equ     $00ff7a54
draw_second_record_attribute   equ     $00ff7a60
draw_record_attribute_group_a  equ     $00ff7a6c
draw_record_attribute_group_b  equ     $00ff7a78
draw_record_attribute_group_c  equ     $00ff7a82

draw_selected_record_attributes_com23:
        ; Draw the first two selected-record attributes.
        move.w    #$8200,$14(a0)
        movea.l   selected_record.l,a2
        clr.w     d0
        move.b    $52(a2),d0
        move.w    #$e1a6,d5
        bsr.w     draw_first_record_attribute
        clr.w     d0
        move.b    $53(a2),d0
        move.w    #$e2a6,d5
        bsr.w     draw_second_record_attribute
        move.w    #$e3a6,d5
        adda.l    #$54,a2
        move.w    #$3,d6
draw_selected_record_attributes_com23_draw_first_group:
        ; Draw four attributes from the first group.
        movem.l   d5-d6,-(a7)
        clr.w     d0
        move.b    (a2)+,d0
        bsr.w     draw_record_attribute_group_a
        movem.l   (a7)+,d5-d6
        addi.w    #$100,d5
        dbra      d6,draw_selected_record_attributes_com23_draw_first_group
        move.w    #$3,d6
draw_selected_record_attributes_com23_draw_second_group:
        ; Draw four attributes from the second group.
        movem.l   d5-d6,-(a7)
        clr.w     d0
        move.b    (a2)+,d0
        bsr.w     draw_record_attribute_group_b
        movem.l   (a7)+,d5-d6
        addi.w    #$100,d5
        dbra      d6,draw_selected_record_attributes_com23_draw_second_group
        move.w    #$0,d6
draw_selected_record_attributes_com23_draw_last_group:
        ; Draw the final attribute.
        movem.l   d5-d6,-(a7)
        clr.w     d0
        move.b    (a2)+,d0
        bsr.w     draw_record_attribute_group_c
        movem.l   (a7)+,d5-d6
        addi.w    #$100,d5
        dbra      d6,draw_selected_record_attributes_com23_draw_last_group
        rts

draw_selected_record_attributes_com23_end:
        ifne    draw_selected_record_attributes_com23_end-draw_selected_record_attributes_com23-$88
        fail    "draw_selected_record_attributes_com23 size changed"
        endif
