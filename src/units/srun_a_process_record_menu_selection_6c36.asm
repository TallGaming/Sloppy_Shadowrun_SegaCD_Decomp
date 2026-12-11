; Process the overlay-local record menu and selected field.
; SRUN_A.P [0x6C36,0x6D52); 284 bytes. The matched row renderer
; uses the same cursor and local menu state. Data and helpers stay separate.

        org     $00ff6c36

menu_event              equ $00ff42dc
wait_task_tick          equ $00ff3250
end_record_task         equ $00ff320e
prepare_menu            equ $00ff6d76
draw_menu_rows          equ $00ff7ca4
prepare_menu_rows       equ $00ff7d64
read_menu_selection     equ $00ff7ad8
publish_selection       equ $00ff6d52

srun_a_process_record_menu_selection_6c36:
        move.w  #$2c,d0
        bsr.w   menu_event
        bsr.w   wait_task_tick
        move.b  #1,$ffcfe9.l
        bsr.w   prepare_menu
        clr.w   $40(a0)
        clr.w   $4a(a0)
        move.w  #1,$46(a0)
        bsr.w   draw_menu_rows
        bsr.w   prepare_menu_rows
.read_selection:
        bsr.w   read_menu_selection
        tst.b   $2d(a0)
        beq.b   .publish
        move.w  #$ffff,$ffced4.l
        move.b  #$ff,$2c(a0)
        move.w  #$2d,d0
        bsr.w   menu_event
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
.publish:
        move.w  $40(a0),d0
        lea     $ffcdea.l,a1
        clr.w   d1
        move.b  (a1,d0.w),d1
        move.w  d1,$ff6c06.l
        clr.w   $ffced4.l
        move.w  $ffc042.l,d0
        mulu.w  #$50,d0
        addi.l  #$ffc090,d0
        movea.l d0,a1
        lsl.w   #2,d1
        adda.w  d1,a1
        move.l  a1,$ff6c02.l
        clr.b   d0
        move.b  (a1),d0
        andi.b  #$7f,d0
        move.w  d0,$ffcff4.l
        bsr.w   publish_selection
        clr.w   $ffced4.l
        clr.b   $ffcfe9.l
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
        move.b  #1,$ffcfe9.l
        move.b  #$ff,$ffc414.l
        bra.w   .read_selection
.finish:
        clr.b   $ffcfe9.l
        move.b  #$ff,$ffc414.l
        move.w  #$1f,d0
        bsr.w   menu_event
        bsr.w   wait_task_tick
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        clr.b   $ffc414.l
        bra.w   end_record_task
