; Run the selected-record grid cursor task.
 ; COM_50.P [0x9C3E,0x9C8A); 76 bytes. The matched cursor
 ; and panel paths supply input, grid state and the parent record.
 ; Helper internals and runtime bounds remain separate.

        org     $00ff9c3e

start_record_panel      equ $00ff2970
prepare_grid_cursor     equ $00ff679c
wait_task_tick          equ $00ff3d3a
read_grid_cursor        equ $00ff9c8a
send_record_action      equ $00ff2f94
end_record_task         equ $00ff3cf8

com_50_process_grid_cursor_task_9c3e:
        move.w  #$ffff,$1e(a0)
        move.w  #$c0,$ffc90a.l
        bsr.w   start_record_panel
        bsr.w   prepare_grid_cursor
        bsr.w   wait_task_tick
        bsr.w   read_grid_cursor
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        tst.w   $21abe4.l
        bne.b   .release
        move.w  #1,d0
        bsr.w   send_record_action
.release:
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        move.w  #$c0,$ffc90a.l
        bra.w   end_record_task
