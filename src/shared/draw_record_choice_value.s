; Draw a value in the record-choice panel.
; COM_10.P [0x71EC,0x7200); 20 bytes in 30 game images.
; Save D1 and A3, select the existing record display table, and call
; the value helper. Matched record-choice panels call this routine.

        org     $00ff71ec

record_display_table           equ     $00ff7756
draw_record_value              equ     $00ff7204

draw_record_choice_value:
        ; Draw the value with the record display table.
        movem.l   d1/a3,-(a7)
        lea.l     record_display_table.l,a3
        bsr.w     draw_record_value
        movem.l   (a7)+,d1/a3
        rts

draw_record_choice_value_end:
        ifne    draw_record_choice_value_end-draw_record_choice_value-$14
        fail    "draw_record_choice_value size changed"
        endif
