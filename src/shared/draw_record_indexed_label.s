; Draw the label selected by the low byte of D0.
; COM_10.P [0x7962,0x7984); 34 bytes in 32 copies.
; Index 24-byte records through the pointer at $21AB92 and pass the entry
; in A3 with D7=$0A to the display helper at entry+$1F0. D5 is restored.
; Helper effects and record index and table bounds are not established.

        org     $00ff7962

label_record_table      equ     $0021ab92

draw_record_indexed_label:
        movem.l d5,-(sp)
        movea.l label_record_table.l,a3
        andi.w  #$00ff,d0
        mulu.w  #$0018,d0
        adda.l  d0,a3
        move.w  #$000a,d7
        bsr.w   draw_record_indexed_label+$1f0
        movem.l (sp)+,d5
        rts

draw_record_indexed_label_end:
        ifne    draw_record_indexed_label_end-draw_record_indexed_label-$22
        fail    "record indexed label size changed"
        endif
