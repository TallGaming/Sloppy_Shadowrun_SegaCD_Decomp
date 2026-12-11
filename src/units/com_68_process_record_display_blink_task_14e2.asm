; Blink a display task while its parent record requests it.
; COM_68.P [0x14E2,0x1502); 32 bytes.
; The matched setup links the parent at +$30 and initializes the timer.

        org     $00ff14e2

end_record_task                 equ $00ff3edc

com_68_process_record_display_blink_task_14e2:
        movea.l $30(a0),a1
        tst.b   $2d(a1)
        beq.w   end_record_task
        subq.b  #1,$22(a0)
        bne.b   .done
        move.b  #8,$22(a0)
        eori.b  #$80,$6(a0)
.done:
        rts
