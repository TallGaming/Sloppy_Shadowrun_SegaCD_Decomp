; Finish the grid-display task when its display helper reports ready.
; COM_68.P [0xA1BA,0xA1D6); 28 bytes.
; The matched grid setup links the originating record at task +$30.

        org     $00ffa1ba

wait_grid_display_ready         equ $00ffa2ea
end_record_task                 equ $00ff3edc

com_68_finish_record_grid_display_task_a1ba:
        bsr.w   wait_grid_display_ready
        bcs.b   .finish
        rts
.finish:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        ori.b   #8,$ffc3ec.l
        bra.w   end_record_task
