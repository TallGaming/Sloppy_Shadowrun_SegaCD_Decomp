; Run the alternate grid-input task and release the originating record.
; COM_10.P [0x9BEE,0x9C3A); 76 bytes in 30 overlays.
; The separately matched grid-input body handles navigation and selection.

        org     $00ff9bee

start_record_panel              equ $00ff2970
prepare_grid_display            equ $00ff674c
wait_task_tick                  equ $00ff3cea
step_grid_input_alt             equ $00ff9c3a
send_display_command            equ $00ff2f94
end_record_task                 equ $00ff3ca8

process_record_grid_input_task_alt:
        move.w  #$ffff,$1e(a0)
        move.w  #$c0,$ffc90a.l
        bsr.w   start_record_panel
        bsr.w   prepare_grid_display
        bsr.w   wait_task_tick
        bsr.w   step_grid_input_alt
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        tst.w   $21abe4.l
        bne.b   .wait_release
        move.w  #1,d0
        bsr.w   send_display_command
.wait_release:
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        move.w  #$c0,$ffc90a.l
        bra.w   end_record_task
