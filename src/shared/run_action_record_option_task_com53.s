; Run the two-stage action record option menu in COM_53-style overlays.
; COM_53.P [0x6540,0x66F0); 432 bytes in three overlays.
; The matched option-list builders provide the choices. Input and the
; selected index remain in the existing shared state fields.

        org     $00ff6540

prepare_action_menu             equ $00ff66f0
build_record_bit_option_list    equ $00ff670e
queue_first_option              equ $00ff679e
select_first_option             equ $00ff687e
clear_first_cursor              equ $00ff6954
update_first_cursor             equ $00ff6944
publish_first_choice            equ $00ff68ba
prepare_second_options          equ $00ff67b2
build_second_options            equ $00ff67d0
queue_second_option             equ $00ff6872
clear_second_cursor             equ $00ff6974
update_second_cursor            equ $00ff6964
publish_second_choice           equ $00ff691c
send_input_feedback             equ $00ff9656
wait_task_tick                  equ $00ff36ee
send_display_command            equ $00ff3c7c
end_record_task                 equ $00ff36ac

run_action_record_option_task_com53:
        bsr.w   prepare_action_menu
        bsr.w   wait_task_tick
        bsr.w   build_record_bit_option_list
        bsr.w   wait_task_tick
        bsr.w   queue_first_option
.first_poll:
        bsr.w   select_first_option
        bsr.w   wait_task_tick
        move.b  $ffb9fa.l,d0
        btst    #0,d0
        bne.b   .first_previous
        btst    #1,d0
        bne.b   .first_next
        move.b  $ffb9f9.l,d0
        btst    #6,d0
        bne.w   .first_accept
        btst    #4,d0
        bne.w   .first_cancel
        rts
.first_previous:
        tst.w   $ffc718.l
        beq.b   .first_previous_done
        bsr.w   clear_first_cursor
        subq.w  #1,$ffc718.l
        bsr.w   update_first_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
.first_previous_done:
        rts
.first_next:
        move.w  $ffc718.l,d0
        addq.w  #1,d0
        cmp.w   $ffc70e.l,d0
        beq.b   .first_next_done
        bsr.w   clear_first_cursor
        addq.w  #1,$ffc718.l
        bsr.w   update_first_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
.first_next_done:
        rts
.first_accept:
        move.w  #2,d0
        bsr.w   send_input_feedback
        bsr.w   publish_first_choice
        cmpi.w  #4,$ffc4cc.l
        beq.w   .second_menu
        bra.w   .close_first
.first_cancel:
        move.w  #3,d0
        bsr.w   send_input_feedback
        clr.w   $ffc4cc.l
.close_first:
        move.w  #$8101,d0
        bsr.w   send_display_command
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task

; Build the second option list or return to the first menu on carry.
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
        move.b  $ffb9f9.l,d0
        btst    #6,d0
        bne.b   .second_accept
        btst    #4,d0
        bne.b   .second_cancel
        move.b  $ffb9fa.l,d0
        btst    #0,d0
        bne.b   .second_previous
        btst    #1,d0
        bne.b   .second_next
        rts
.second_previous:
        tst.w   $ffc71a.l
        beq.b   .second_previous_done
        bsr.w   clear_second_cursor
        subq.w  #1,$ffc71a.l
        bsr.w   update_second_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
.second_previous_done:
        rts
.second_next:
        move.w  $ffc71a.l,d0
        addq.w  #1,d0
        cmp.w   $ffc710.l,d0
        beq.b   .second_next_done
        bsr.w   clear_second_cursor
        addq.w  #1,$ffc71a.l
        bsr.w   update_second_cursor
        move.w  #1,d0
        bsr.w   send_input_feedback
.second_next_done:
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
