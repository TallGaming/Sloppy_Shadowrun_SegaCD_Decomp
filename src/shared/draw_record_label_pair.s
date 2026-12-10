; Draw two lines in the selected-record display.
; COM_10.P [0x7984,0x799A); 22 bytes in 33 game images.
; Call the existing record-label helper at D5 and again at D5+$80.
; Restore D5 before returning. The matched record-panel draw calls here.

        org     $00ff7984

draw_record_label_line         equ     $00ff799a

draw_record_label_pair:
        ; Draw both lines and restore the display position.
        movem.l   d5,-(a7)
        bsr.w     draw_record_label_line
        addi.w    #$80,d5
        bsr.w     draw_record_label_line
        movem.l   (a7)+,d5
        rts

draw_record_label_pair_end:
        ifne    draw_record_label_pair_end-draw_record_label_pair-$16
        fail    "draw_record_label_pair size changed"
        endif
