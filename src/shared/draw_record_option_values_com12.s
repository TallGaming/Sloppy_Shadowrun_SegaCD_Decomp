; Draw selected-record option values for COM_12.
; COM_12.P [0x7A0E,0x7A60); 82 bytes in 2 game images.
; Scan six option bytes beginning at selected-record offset +$5C.
; For eligible values, call the matched record display and choice-field
; helpers. Record, table and display bounds remain unproven.

        org     $00ff7a0e

selected_record                equ     $0021abd4
record_option_table            equ     $0021ab3c
lookup_record_display_value    equ     $00ff7a60
lookup_record_option_data      equ     $00ffaf2c
copy_record_choice_fields      equ     $00ff7b9a
draw_record_option_header      equ     $00ff7b4e

draw_record_option_values_com12:
        ; Prepare the selected-record option scan.
        movea.l   selected_record.l,a1
        adda.w    #$5c,a1
        move.w    #$c310,d5
        move.w    #$5,d6
draw_record_option_values_com12_next_option:
        ; Process the next option.
        move.b    (a1)+,d0
        beq.b     draw_record_option_values_com12_advance_option
        cmpi.b    #$11,d0
        beq.b     draw_record_option_values_com12_advance_option
        movem.l   d5,-(a7)
        movem.l   d5-d6/a1,-(a7)
        move.w    #$5,d1
        sub.w     d6,d1
        bsr.w     lookup_record_display_value
        bsr.w     lookup_record_option_data
        lea.l     record_option_table.l,a1
        bsr.w     copy_record_choice_fields
        movem.l   (a7)+,d5-d6/a1
        bsr.w     draw_record_option_header
        movem.l   (a7)+,d5
        addi.w    #$100,d5
draw_record_option_values_com12_advance_option:
        ; Advance to the next option.
        dbra      d6,draw_record_option_values_com12_next_option
        rts

draw_record_option_values_com12_end:
        ifne    draw_record_option_values_com12_end-draw_record_option_values_com12-$52
        fail    "draw_record_option_values_com12 size changed"
        endif
