; Draw the second group of record-status values for COM_23.
; COM_23.P [0x76B6,0x76EC); 54 bytes in 2 game images.
; Pass the two status bytes to the existing status-bar helper, then
; tail-branch to the matched decimal display helper. The record-status
; path supplies these values.

        org     $00ff76b6

first_status_byte              equ     $00ffc700
second_status_byte             equ     $00ffc701
status_value                   equ     $00ffc6fd
status_table                   equ     $00ff7b66
draw_record_status_bar         equ     $00ff76ec
draw_record_decimal_value      equ     $00ff78b4

draw_second_record_status_values_com23:
        ; Draw the second record-status value group.
        clr.w     d4
        move.b    first_status_byte.l,d4
        move.w    #$c69e,d5
        bsr.w     draw_record_status_bar
        clr.w     d4
        move.b    second_status_byte.l,d4
        move.w    #$c79e,d5
        bsr.w     draw_record_status_bar
        clr.l     d0
        move.b    status_value.l,d0
        move.w    #$c5b2,d5
        lea.l     status_table.l,a3
        bra.w     draw_record_decimal_value

draw_second_record_status_values_com23_end:
        ifne    draw_second_record_status_values_com23_end-draw_second_record_status_values_com23-$36
        fail    "draw_second_record_status_values_com23 size changed"
        endif
