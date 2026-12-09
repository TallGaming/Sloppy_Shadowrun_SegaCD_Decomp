; Draw the second selected-record value panel.
; COM_10.P [0x5D4E,0x5D8A), 60 bytes in 32 COM overlays.
; The panel uses value $21AC36 and counter $21ABF0. The helper at +$428
; selects its base, +$8E prepares it and +$49E draws the digits. D5 is
; saved across the draw helpers. The last store updates word +$04 of the
; display record at offset $A8 in the pointer table at $FFCE86. D0, D1,
; D2, D3, D5, A3 and condition codes can change; helper side effects apply.
; The digit helper uses the VDP and clears the interrupt mask after each
; row. Table, pointer and digit bounds are not proven.

        org     $00ff5d4e

second_record_value     equ     $0021ac36
record_counter          equ     $0021abf0
display_pointer_table   equ     $00ffce86

draw_second_record_value_panel:
        move.w  #$007c,d0
        move.w  second_record_value.l,d1
        move.w  #1,d5
        bsr.w   draw_second_record_value_panel+$428
        movem.l d5,-(a7)
        bsr.w   draw_second_record_value_panel+$8e
        move.w  record_counter.l,d1
        bsr.w   draw_second_record_value_panel+$49e
        movem.l (a7)+,d5
        move.w  #$00a8,d0
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$04(a3)
        rts

draw_second_record_value_panel_end:
        ifne    draw_second_record_value_panel_end-draw_second_record_value_panel-$3c
        fail    "second record value panel size changed"
        endif
