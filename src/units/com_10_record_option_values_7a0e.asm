; Shadowrun Sega CD -- COM_10.P record-option values at +0x7A0E
;
; Canonical [0x7A0E,0x7A60), 82 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6CD0 enter this routine. Its layout
; and record-option state match the maintained COM_30 value path. It
; displays option values through existing overlay helpers.
; Record and table bounds and runtime behavior remain unproven.

        org     $00ff7a0e

selected_record                equ     $0021abd4
record_option_table            equ     $0021ab3c
lookup_record_display_value    equ     $00ff7a60
lookup_record_option_data      equ     $00ffaf30
copy_record_choice_fields      equ     $00ff7b9a
draw_record_option_header      equ     $00ff7b4e

com_10_record_option_values_7a0e:
        ; Prepare the selected-record option scan.
        movea.l   selected_record.l,a1
        adda.w    #$5c,a1
        move.w    #$c310,d5
        move.w    #$5,d6
com_10_record_option_values_7a0e_next_option:
        ; Process the next option.
        move.b    (a1)+,d0
        beq.b     com_10_record_option_values_7a0e_advance_option
        cmpi.b    #$11,d0
        beq.b     com_10_record_option_values_7a0e_advance_option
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
com_10_record_option_values_7a0e_advance_option:
        ; Advance to the next option.
        dbra      d6,com_10_record_option_values_7a0e_next_option
        rts

com_10_record_option_values_7a0e_end:
        ifne    com_10_record_option_values_7a0e_end-$00ff7a60
        fail    "com_10_record_option_values_7a0e size changed"
        endif
