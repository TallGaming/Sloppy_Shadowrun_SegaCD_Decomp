; Process the overlay-local menu selection record.
; SRUN_A.P [0x7864,0x7944); 224 bytes. The matched setup registers
; this callback; the matched row renderer consumes its cursor state.
; Menu data and helper internals stay separate.

        org     $00ff7864

menu_event              equ $00ff42dc
wait_task_tick          equ $00ff3250
end_record_task         equ $00ff320e
prepare_menu            equ $00ff7944
draw_menu_rows          equ $00ff7ca4
prepare_menu_rows       equ $00ff7d64
read_menu_selection     equ $00ff7ad8
publish_selection       equ $00ff7c54

srun_a_process_local_menu_selection_7864:
        move.w  #$1e,d0
        bsr.w   menu_event
        bsr.w   wait_task_tick
        bsr.w   prepare_menu
        clr.b   $ffcfe9.l
        clr.w   $40(a0)
        clr.w   $4a(a0)
        bsr.w   draw_menu_rows
        bsr.w   prepare_menu_rows
.read_selection:
        bsr.w   read_menu_selection
        tst.b   $2d(a0)
        beq.b   .publish
        move.w  #$ffff,$ffced4.l
        move.b  #$ff,$2c(a0)
        move.w  #$1f,d0
        bsr.w   menu_event
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
.publish:
        bsr.w   publish_selection
        clr.w   $ffced4.l
        tst.w   $20(a0)
        bne.b   .wait_external
        move.w  #$1f,d0
        bsr.w   menu_event
        bsr.w   wait_task_tick
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
.wait_external:
        clr.b   $ffc414.l
        move.b  #$ff,$ffcfe8.l
.wait_result:
        bsr.w   wait_task_tick
        cmpi.b  #1,$ffcfe8.l
        beq.b   .retry
        cmpi.b  #0,$ffcfe8.l
        beq.b   .finish
        rts
.retry:
        move.b  #$ff,$ffc414.l
        bra.w   .read_selection
.finish:
        move.b  #$ff,$ffc414.l
        move.w  #$1f,d0
        bsr.w   menu_event
        bsr.w   wait_task_tick
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
