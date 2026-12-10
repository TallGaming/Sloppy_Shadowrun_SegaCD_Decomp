; Draw the second group of selected-record status values.
; COM_42.P [0x7ACC,0x7B02); 54 bytes in 6 game images.
; Pass the two status bytes to the existing field helper, then tail
; branch to the decimal value helper. The matched record-status routine
; calls this function.

        org     $00ff7acc

first_status_byte              equ     $00ffc79a
second_status_byte             equ     $00ffc79b
status_value                   equ     $00ffc797
status_table                   equ     $00ff7f7c
draw_status_field              equ     $00ff7b02
draw_record_decimal_value      equ     $00ff7cca

draw_second_record_status_values_com42:
        ; Draw the two status fields.
        clr.w     d4
        move.b    first_status_byte.l,d4
        move.w    #$c69e,d5
        bsr.w     draw_status_field
        clr.w     d4
        move.b    second_status_byte.l,d4
        move.w    #$c79e,d5
        bsr.w     draw_status_field
        ; Prepare the final status value.
        clr.l     d0
        move.b    status_value.l,d0
        move.w    #$c5b2,d5
        lea.l     status_table.l,a3
        bra.w     draw_record_decimal_value

draw_second_record_status_values_com42_end:
        ifne    draw_second_record_status_values_com42_end-draw_second_record_status_values_com42-$36
        fail    "draw_second_record_status_values_com42 size changed"
        endif
