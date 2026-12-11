; Run the record option panel until the player confirms or cancels.
; COM_68.P [0x5360,0x54DC); 380 bytes.
; The task builds one of three option lists, publishes the selected value,
; and releases its parent record. Helper side effects remain separate.

        org     $00ff5360

wait_task_tick                  equ $00ff3f1e
end_record_task                 equ $00ff3edc
initialize_panel                equ $00ff54dc
build_record_bit_options        equ $00ff54fa
queue_record_bit_choice         equ $00ff558e
prepare_selected_options        equ $00ff559a
build_selected_record_options   equ $00ff55b8
queue_record_choice             equ $00ff5656
prepare_buffered_options        equ $00ff5662
build_buffered_options          equ $00ff5680
finish_panel_setup              equ $00ff56c2
publish_record_bit_value        equ $00ff56f2
publish_selected_record_value   equ $00ff5744
publish_option_index_value      equ $00ff5770
read_panel_input                equ $00ff28f4
send_panel_command              equ $00ff31e8
option_result                   equ $0021abec

com_68_run_record_panel_interaction_task_5360:
        move.w  #1,$44(a0)
        bsr.w   initialize_panel
        bsr.w   wait_task_tick
        bsr.w   build_record_bit_options
        bsr.w   wait_task_tick
        bsr.w   queue_record_bit_choice
.panel_iteration:
        move.w  #1,$44(a0)
        move.w  #1,$46(a0)
        move.w  $ffceca.l,$42(a0)
        bsr.w   finish_panel_setup
        bsr.w   wait_task_tick
        bsr.w   read_panel_input
        tst.b   $2d(a0)
        beq.b   .read_selection
        move.w  #7,option_result.l
        bra.w   .finish_bit_choice
.read_selection:
        bsr.w   publish_record_bit_value
        cmpi.w  #4,option_result.l
        beq.w   .selected_options
        cmpi.w  #5,option_result.l
        beq.w   .buffered_options

; A separate cancel state can override the published choice.
.finish_bit_choice:
        btst.b  #7,$ffc3f8.l
        beq.b   .close_bit_panel
        move.w  #$ffff,option_result.l
.close_bit_panel:
        move.w  #$8101,d0
        bsr.w   send_panel_command
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task

; Option type 4 uses the selected record to build its next list.
.selected_options:
        move.w  #2,$44(a0)
        move.w  #1,$46(a0)
        bsr.w   prepare_selected_options
        bsr.w   wait_task_tick
        bsr.w   build_selected_record_options
        bcc.b   .selected_ready
        bra.w   .panel_iteration
.selected_ready:
        bsr.w   wait_task_tick
        bsr.w   queue_record_choice
        bsr.w   wait_task_tick
        bsr.w   read_panel_input
        tst.b   $2d(a0)
        beq.b   .publish_selected
        move.w  #$8102,d0
        bsr.w   send_panel_command
        bsr.w   wait_task_tick
        bra.w   .panel_iteration
.publish_selected:
        bsr.w   publish_selected_record_value
        move.w  #$8102,d0
        bsr.w   send_panel_command
        bsr.w   wait_task_tick
        move.w  #$8101,d0
        bsr.w   send_panel_command
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task

; Option type 5 uses the buffered record list.
.buffered_options:
        move.w  #2,$44(a0)
        move.w  #1,$46(a0)
        bsr.w   prepare_buffered_options
        bsr.w   wait_task_tick
        bsr.w   build_buffered_options
        bcc.b   .buffered_ready
        bra.w   .panel_iteration
.buffered_ready:
        bsr.w   wait_task_tick
        bsr.w   queue_record_choice
        bsr.w   wait_task_tick
        bsr.w   read_panel_input
        tst.b   $2d(a0)
        beq.b   .publish_buffered
        move.w  #$8102,d0
        bsr.w   send_panel_command
        bsr.w   wait_task_tick
        bra.w   .panel_iteration
.publish_buffered:
        bsr.w   publish_option_index_value
        move.w  #$8102,d0
        bsr.w   send_panel_command
        bsr.w   wait_task_tick
        move.w  #$8101,d0
        bsr.w   send_panel_command
        move.b  #$ff,$2c(a0)
        bsr.w   wait_task_tick
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   end_record_task
