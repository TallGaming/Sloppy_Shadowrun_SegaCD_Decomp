; Blink a display task while its parent record requests it.
; COM_23.P [0x171C,0x173C); 32 bytes in shared overlays.
; The matched setup links the parent at +$30 and initializes the timer.

        org     $00ff171c

end_record_task                 equ $00ff3108

process_record_display_blink_task_com23:
        movea.l $30(a0),a1
        tst.b   $2d(a1)
        beq.w   end_record_task
        subq.b  #1,$22(a0)
        bne.b   .done
        move.b  #8,$22(a0)
        eori.b  #$80,$6(a0)
.done:
        rts
