; Run the matched grid-cursor input path and release its parent.
 ; COM_50.P [0x991A,0x9950); 54 bytes. Matched helpers
 ; process grid input and save the selected-record view.

        org     $00ff991a

read_grid_cursor        equ $00ff9950
send_record_action      equ $00ff2f94
save_record_view        equ $00ff9c22
end_record_task         equ $00ff3cf8

com_50_process_grid_cursor_exit_task_991a:
        clr.b   $2d(a0)
        move.w  #$ffff,$1e(a0)
        move.w  #$c0,$ffc90a.l
        bsr.w   read_grid_cursor
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        tst.w   $21abe4.l
        bne.b   .save_view
        move.w  #$1c,d0
        bsr.w   send_record_action
.save_view:
        bsr.w   save_record_view
        bra.w   end_record_task
