; Shadowrun Sega CD -- draw a record-indexed label.
;
; Reference SRUN_A.P [0x726C,0x728E), 34 bytes; 1 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing draw_record_indexed_label path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff726c

label_record_table      equ     $0021ab92

srun_a_draw_record_indexed_label_726c:
        movem.l d5,-(sp)
        movea.l label_record_table.l,a3
        andi.w  #$00ff,d0
        mulu.w  #$0018,d0
        adda.l  d0,a3
        move.w  #$000a,d7
        bsr.w   srun_a_draw_record_indexed_label_726c+$bea
        movem.l (sp)+,d5
        rts

srun_a_draw_record_indexed_label_726c_end:
        ifne    srun_a_draw_record_indexed_label_726c_end-srun_a_draw_record_indexed_label_726c-$22
        fail    "record indexed label size changed"
        endif
