; Run the record option display in COM_23/24.
; COM_23.P [0x8246,0x8380), callback +0x824A; two overlays.
; The first instruction is an internal loop target. The option builders and
; auxiliary-state update are separately matched routines.

        org     $00ff8246

wait_task_tick                  equ $00ff314a
end_record_task                 equ $00ff3108
prepare_scene_panel             equ $00ff3bb0
begin_scene_record_callback     equ $00ff2e3a
prepare_record_options          equ $00ff86a8
initialize_option_display       equ $00ff8380
build_record_bit_options        equ $00ff839e
queue_first_option              equ $00ff8434
prepare_second_option           equ $00ff8440
build_record_option_display     equ $00ff846a
queue_second_option             equ $00ff8518
find_record_option_index        equ $00ff8524
select_record_option_value      equ $00ff8554
read_record_option_input        equ $00ff85d0
publish_record_option_value     equ $00ff85a8
update_record_choice_auxiliary  equ $00ff8700
send_display_command            equ $00ff36da

wait_record_option_task:
        bsr.w   wait_task_tick
process_record_option_display_task_com23:
        tst.w   $ffc750.l
        bne.w   .open_panel
        tst.b   $ffc6d9.l
        bne.b   .check_mode
        rts
.check_mode:
        cmpi.b  #2,$ffc6d9.l
        beq.w   .open_panel
        move.w  $ffc600.l,d0
        lsl.w   #1,d0
        lea     $ffb45c.l,a1
        clr.l   d1
        move.w  (a1,d0.w),d1
        bne.b   .publish_script
        rts
.publish_script:
        addi.l  #$210000,d1
        move.l  d1,$ffb90c.l
        clr.b   $ffb914.l
        bra.w   end_record_task

; Build the first option list and run its input loop.
.open_panel:
        lea     $ff2fba.l,a2
        move.b  #3,d0
        bsr.w   prepare_scene_panel
        bsr.w   begin_scene_record_callback
        bsr.w   prepare_record_options
        bsr.w   wait_task_tick
        bsr.w   initialize_option_display
        bsr.w   wait_task_tick
        bsr.w   build_record_bit_options
        bsr.w   wait_task_tick
        bsr.w   queue_first_option
.first_option:
        move.w  #0,$44(a0)
        move.w  #1,$46(a0)
        tst.w   $ffc750.l
        beq.b   .first_ready
        clr.w   $46(a0)
.first_ready:
        move.w  $ffc60e.l,$42(a0)
        bsr.w   find_record_option_index
        bsr.w   wait_task_tick
        bsr.w   read_record_option_input
        tst.b   $2d(a0)
        beq.b   .open_second
        move.b  #$ff,$2c(a0)
        move.w  #$8000,d0
        bsr.w   send_display_command
        bsr.w   wait_task_tick
        bra.w   wait_record_option_task

; Run the second option list and publish or cancel its selection.
.open_second:
        bsr.w   select_record_option_value
        move.w  #1,$44(a0)
        move.w  #1,$46(a0)
        bsr.w   prepare_second_option
        bsr.w   wait_task_tick
        bsr.w   build_record_option_display
        bsr.w   wait_task_tick
        bsr.w   queue_second_option
        bsr.w   wait_task_tick
        bsr.w   read_record_option_input
        tst.b   $2d(a0)
        beq.b   .accept_second
        move.w  #$8101,d0
        bsr.w   send_display_command
        bsr.w   wait_task_tick
        bra.w   .first_option
.accept_second:
        bsr.w   publish_record_option_value
        move.w  #$8101,d0
        bsr.w   send_display_command
        bsr.w   wait_task_tick
        move.w  #$8100,d0
        bsr.w   send_display_command
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        bsr.w   update_record_choice_auxiliary
        clr.b   $ffb914.l
        bra.w   end_record_task
