; Finish the grid-display task when its display helper reports ready.
; COM_10.P [0xA24A,0xA266); 28 bytes in 31 overlays.
; The matched grid setup links the originating record at task +$30.

        org     $00ffa24a

wait_grid_display_ready         equ $00ffa362
end_record_task                 equ $00ff3ca8

finish_record_grid_display_task:
        bsr.w   wait_grid_display_ready
        bcs.b   .finish
        rts
.finish:
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        ori.b   #8,$ffc3ec.l
        bra.w   end_record_task
