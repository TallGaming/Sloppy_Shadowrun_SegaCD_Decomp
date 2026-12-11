; Blink a display task while its parent record requests it.
; COM_10.P [0x14A4,0x14C4); 32 bytes in 30 overlays.
; The matched setup links the parent at +$30 and initializes the timer.

        org     $00ff14a4

end_record_task                 equ $00ff3ca8

process_record_display_blink_task:
        movea.l $30(a0),a1
        tst.b   $2d(a1)
        beq.w   end_record_task
        subq.b  #1,$22(a0)
        bne.b   .done
        move.b  #8,$22(a0)
        eori.b  #$80,$6(a0)
.done:
        rts
