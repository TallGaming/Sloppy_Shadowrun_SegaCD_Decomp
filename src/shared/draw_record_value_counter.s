; Fill a record-value counter panel and draw its digits.
; COM_10.P [0x5D8A,0x5DDC), 82 bytes in 30 COM overlays.
;
; The display pointer table at $FFCE86 supplies records at byte offsets
; $B0 and $A4. The first receives panel words +$08 and +$14; the second
; receives word +$04. The value at $21ABF0 is drawn through VDP port
; $C00000; the address helper uses $C00004. D0-D3, D5, A3 and condition
; codes change. D4, D6, D7, A0-A2 and A4-A6 are preserved; A7 is balanced.
; D5 is saved across both drawing calls. The digit renderer clears the
; interrupt mask. The display queue at $FFC93A can be full.
; entry+$3EC selects the base, entry-$2DF6 queues the display record,
; and entry+$462 draws the digits. Lookup and digit bounds are unproven.

        org     $00ff5d8a

display_pointer_table   equ     $00ffce86
record_counter          equ     $0021abf0

draw_record_value_counter:
        move.w  #$00b0,d0
        move.w  #0,d5
        bsr.w   draw_record_value_counter+$3ec
        movem.l d5,-(a7)
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$08(a3)
        addi.w  #$0100,d5
        move.w  d5,$14(a3)
        addi.w  #$0014,d5
        lsr.w   #2,d0
        bsr.w   draw_record_value_counter-$2df6
        move.w  record_counter.l,d1
        bsr.w   draw_record_value_counter+$462
        movem.l (a7)+,d5
        move.w  #$00a4,d0
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$04(a3)
        rts

draw_record_value_counter_end:
        ifne    draw_record_value_counter_end-draw_record_value_counter-$52
        fail    "record value counter size changed"
        endif
