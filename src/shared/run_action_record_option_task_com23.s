; Run the two-stage action record option menu in COM_23/24.
; COM_23.P [0x60CE,0x6294); 454 bytes in two overlays.
; The matched option-list builders supply choices. The existing input,
; cursor and result fields remain owned by the calling record system.

        org     $00ff60ce

prepare_action_menu             equ $00ff6294
build_record_bit_options        equ $00ff62b2
queue_first_option              equ $00ff6342
select_first_option             equ $00ff6422
clear_first_cursor              equ $00ff64f6
update_first_cursor             equ $00ff64e6
publish_first_choice            equ $00ff645e
prepare_second_options          equ $00ff6356
build_second_options            equ $00ff6374
queue_second_option             equ $00ff6416
clear_second_cursor             equ $00ff6516
update_second_cursor            equ $00ff6506
publish_second_choice           equ $00ff64be
send_input_feedback             equ $00ff8856
wait_task_tick                  equ $00ff314a
send_display_command            equ $00ff36da
end_record_task                 equ $00ff3108

run_action_record_option_task_com23:
        bsr.w   prepare_action_menu
        bsr.w   wait_task_tick
        bsr.w   build_record_bit_options
        bsr.w   wait_task_tick
        bsr.w   queue_first_option
.first_poll:
        bsr.w   select_first_option
        bsr.w   wait_task_tick
        move.b  $ffb8fa.l,d0
        btst    #0,d0
        bne.b   .first_previous
        btst    #1,d0
        bne.b   .first_next
        move.b  $ffb8f9.l,d0
        btst    #6,d0
        bne.w   .first_accept
        btst    #4,d0
        bne.w   .first_cancel
        rts
.first_previous:
        bsr.w   clear_first_cursor
        subq.w  #1,$ffc618.l
        bpl.b   .first_previous_ready
        move.w  $ffc60e.l,$ffc618.l
        subq.w  #1,$ffc618.l
.first_previous_ready:
        bsr.w   update_first_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
        rts
.first_next:
        bsr.w   clear_first_cursor
        move.w  $ffc618.l,d0
        addq.w  #1,d0
        cmp.w   $ffc60e.l,d0
        bcs.b   .first_next_ready
        clr.w   d0
.first_next_ready:
        move.w  d0,$ffc618.l
        bsr.w   update_first_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
        rts
.first_accept:
        move.w  #2,d0
        bsr.w   send_input_feedback
        bsr.w   publish_first_choice
        cmpi.w  #4,$ffc3cc.l
        beq.w   .second_menu
        bra.w   .close_first
.first_cancel:
        move.w  #3,d0
        bsr.w   send_input_feedback
        move.w  #6,$ffc3cc.l
.close_first:
        move.w  #$8101,d0
        bsr.w   send_display_command
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task

; Build the second list or return to the first list on carry.
.second_menu:
        bsr.w   prepare_second_options
        bsr.w   wait_task_tick
        bsr.w   build_second_options
        bcc.b   .second_ready
        bra.w   .first_poll
.second_ready:
        bsr.w   wait_task_tick
        bsr.w   queue_second_option
.second_poll:
        bsr.w   wait_task_tick
        move.b  $ffb8f9.l,d0
        btst    #6,d0
        bne.w   .second_accept
        btst    #4,d0
        bne.b   .second_cancel
        move.b  $ffb8fa.l,d0
        btst    #0,d0
        bne.b   .second_previous
        btst    #1,d0
        bne.b   .second_next
        rts
.second_previous:
        bsr.w   clear_second_cursor
        subq.w  #1,$ffc61a.l
        bpl.b   .second_previous_ready
        move.w  $ffc610.l,$ffc61a.l
        subq.w  #1,$ffc61a.l
.second_previous_ready:
        bsr.w   update_second_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
        rts
.second_next:
        bsr.w   clear_second_cursor
        move.w  $ffc61a.l,d0
        addq.w  #1,d0
        cmp.w   $ffc610.l,d0
        bcs.b   .second_next_ready
        clr.w   d0
.second_next_ready:
        bsr.w   update_second_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
        rts
.second_cancel:
        move.w  #3,d0
        bsr.w   send_input_feedback
        move.w  #$8102,d0
        bsr.w   send_display_command
        bsr.w   wait_task_tick
        bra.w   .first_poll
.second_accept:
        move.w  #2,d0
        bsr.w   send_input_feedback
        bsr.w   publish_second_choice
        move.w  #$8102,d0
        bsr.w   send_display_command
        bsr.w   wait_task_tick
        move.w  #$8101,d0
        bsr.w   send_display_command
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task
