; COM_50.P +$47A2 | 1 mapped copy.
; Capture the selected record and dispatch the action by its state.
; The second range builds the result list and advances the record panels.
; The eight skipped bytes stay in the original overlay.

        org     $00ff47a2

start_action             equ     $00ff1472
action_kind              equ     $0021aae4
grid_index               equ     $0021aba2
active_record            equ     $0021abd4
selected_record          equ     $0021abda
partner_record           equ     $0021abde
action_value             equ     $0021abe4
action_state             equ     $0021abe6
result_flag              equ     $0021abf0
current_result           equ     $0021abf2
saved_result             equ     $0021abf4
action_flags             equ     $0021ac16
choice_flag              equ     $0021ac17
result_mode              equ     $0021ad52
result_field_a           equ     $0021ad5e
result_field_b           equ     $0021ad60
result_field_c           equ     $0021ad62
result_callback          equ     $0021ad88
display_buffer           equ     $0023e800
queue_word               equ     $00ff2f94
wait_tick                equ     $00ff3d3a
finish_turn              equ     $00ff4134
resume_choice            equ     $00ff429e
resume_action            equ     $00ff460e
resume_result            equ     $00ff4912
record_display_task      equ     $00ff54d4
build_result_list        equ     $00ff5748
capture_context          equ     $00ff57d4
run_record_action        equ     $00ff582c
run_value_sequence       equ     $00ff58ae
run_display_sequence     equ     $00ff59a4
run_selection_panel      equ     $00ff5a72
run_value_panels         equ     $00ff5ae4
selection_panel          equ     $00ff5b5e
run_sequence_and_resume  equ     $00ff5bb0
prepare_result           equ     $00ff5bd2
open_value_panel         equ     $00ff5c98
update_value_panel       equ     $00ff5cac
draw_value_panel         equ     $00ff5d4a
draw_count_panel         equ     $00ff5eea
continue_value_panels    equ     $00ff6082
begin_effect             equ     $00ff9fe6
end_effect               equ     $00ffa00a
compute_metric           equ     $00ffaf44
sum_choice_values        equ     $00ffafc6
scene_index              equ     $00ffbd30
input_edges              equ     $00ffc3f9
record_buffer            equ     $00ffd000

run_selected_record_turn:
        clr.w   action_flags.l
        bsr.w   capture_context
        move.w  #$1,action_state.l
        movea.l selected_record.l,a1
        bsr.w   run_record_action
        move.w  action_value.l,d0
        beq.w   return_to_action
        movea.l selected_record.l,a1
        move.b  #$7,$7c(a1)
        bsr.w   wait_tick
        movea.l selected_record.l,a1
        tst.b   $7c(a1)
        beq.b   check_action
        rts

check_action:
        cmpi.w  #$0,action_kind.l
        beq.w   prepare_list
        cmpi.w  #$2,action_kind.l
        beq.w   prepare_list
        cmpi.w  #$5,action_kind.l
        beq.w   prepare_list
        bsr.w   begin_effect
        bsr.w   wait_tick
        bsr.w   end_effect
        bsr.w   wait_tick
        tst.b   $2c(a0)
        beq.b   process_selected
        rts

process_selected:
        movea.l selected_record.l,a1
        bsr.w   run_value_sequence
        move.w  current_result.l,saved_result.l
        cmpi.w  #$4,action_kind.l
        beq.w   check_result
        tst.w   current_result.l
        bne.b   clear_choice
        bsr.w   continue_value_panels
        bra.w   display_selection

clear_choice:
        clr.b   choice_flag.l
        bsr.w   wait_tick
        movea.l partner_record.l,a1
        bsr.w   run_display_sequence
        bsr.w   run_value_panels
        bsr.w   wait_tick
        move.w  #$2b,d0
        bsr.w   queue_word
        bsr.w   wait_tick

display_selection:
        movea.l selected_record.l,a1
        bsr.w   run_selection_panel
        move.w  current_result.l,saved_result.l
        bsr.w   selection_panel
        bsr.w   wait_tick
        bsr.w   run_sequence_and_resume
        movea.l selected_record.l,a1
        move.b  #$6,$7c(a1)
        cmpi.b  #$4,$47(a1)
        bcs.b   display_partner
        cmpi.b  #$4,$78(a1)
        bcc.b   display_partner
        move.b  $57(a1),$46(a1)

display_partner:
        movea.l partner_record.l,a1
        move.b  #$6,$7c(a1)
        bsr.w   wait_tick
        movea.l selected_record.l,a1
        movea.l partner_record.l,a2
        move.b  $7c(a1),d0
        or.b    $7c(a2),d0
        beq.w   finish_turn
        rts

return_to_action:
        bra.w   resume_action

check_result:
        tst.w   current_result.l
        beq.b   display_selection
        move.b  #$2,result_mode.l
        move.l  #resume_result,result_callback.l
        move.l  partner_record.l,active_record.l
        bra.w   resume_choice

; Keep the intervening bytes in the original image.
        ds.b    8

prepare_list:
        move.w  #$1,d0
        bsr.w   queue_word
        bsr.w   wait_tick
        move.w  #$ffff,result_flag.l
        movea.l selected_record.l,a1
        bsr.w   sum_choice_values
        tst.w   scene_index.l
        bne.b   build_list
        movea.l selected_record.l,a1
        cmpi.b  #$3,$47(a1)
        bne.b   build_list
        bsr.w   record_display_task
        bsr.w   wait_tick
        tst.b   $2c(a0)
        beq.b   save_result
        rts

build_list:
        bsr.w   build_result_list

save_result:
        move.w  current_result.l,saved_result.l
        bsr.w   prepare_result
        move.l  #$23e800,$60(a0)
        move.w  result_field_a.l,$70(a0)
        move.w  result_field_b.l,$72(a0)
        clr.w   $76(a0)
        move.l  result_field_c.l,$64(a0)

save_record_fields:
        move.w  $70(a0),$74(a0)
        move.l  $60(a0),$68(a0)
        move.l  $64(a0),$6c(a0)

read_list_item:
        movea.l $68(a0),a3
        movea.l $6c(a0),a4
        cmpi.w  #$8000,(a3)
        beq.w   next_result
        clr.w   d0
        move.b  (a4),d0
        cmpi.b  #$20,d0
        bcc.w   next_result
        move.w  d0,action_value.l
        mulu.w  #$80,d0
        addi.l  #record_buffer,d0
        movea.l d0,a5
        btst.b  #$6,$7(a5)
        beq.w   next_result
        btst.b  #$5,$7(a5)
        bne.w   next_result
        move.l  a5,partner_record.l
        bsr.w   begin_effect
        bsr.w   wait_tick
        bsr.w   end_effect
        bsr.w   wait_tick
        tst.b   $2c(a0)
        beq.b   prepare_panel
        rts

prepare_panel:
        bsr.w   open_value_panel
        bsr.w   update_value_panel
        bsr.w   wait_tick
        movea.l selected_record.l,a1
        bsr.w   compute_metric
        tst.w   scene_index.l
        bne.b   wait_panel
        bsr.w   draw_value_panel

wait_panel:
        bsr.w   wait_tick
        tst.w   scene_index.l
        bne.b   wait_input
        move.w  saved_result.l,current_result.l
        bsr.w   draw_count_panel

wait_input:
        bsr.w   wait_tick
        bsr.w   start_action
        bsr.w   wait_tick
        move.b  input_edges.l,d0
        btst.l  #$6,d0
        bne.b   close_panel
        rts

close_panel:
        clr.b   $2d(a0)
        tst.w   current_result.l
        bne.b   reset_choice
        bsr.w   continue_value_panels
        bra.w   request_action

reset_choice:
        clr.b   choice_flag.l
        bsr.w   wait_tick
        movea.l partner_record.l,a1
        bsr.w   run_display_sequence
        bsr.w   run_value_panels
        bsr.w   wait_tick

request_action:
        move.w  #$2b,d0
        bsr.w   queue_word
        addq.w  #$1,$76(a0)
        bsr.w   wait_tick

next_result:
        addq.l  #$2,$68(a0)
        addq.l  #$2,$6c(a0)
        subq.w  #$1,$74(a0)
        bne.w   read_list_item
        move.l  $60(a0),d0
        add.w   result_field_a.l,d0
        add.w   result_field_a.l,d0
        move.l  d0,$60(a0)
        move.l  $64(a0),d0
        add.w   grid_index.l,d0
        add.w   grid_index.l,d0
        move.l  d0,$64(a0)
        subq.w  #$1,$72(a0)
        bne.w   save_record_fields
        tst.w   $76(a0)
        beq.w   display_final_record
        move.w  #$2b,d0
        bsr.w   queue_word
        bsr.w   wait_tick
        movea.l selected_record.l,a1
        bsr.w   run_selection_panel
        move.w  current_result.l,saved_result.l
        bsr.w   selection_panel
        bsr.w   wait_tick
        bsr.w   run_sequence_and_resume

display_final_record:
        movea.l selected_record.l,a1
        move.b  #$6,$7c(a1)
        movea.l partner_record.l,a1
        move.b  #$6,$7c(a1)
        bsr.w   wait_tick
        movea.l selected_record.l,a1
        movea.l partner_record.l,a2
        move.b  $7c(a1),d0
        or.b    $7c(a2),d0
        beq.b   return_to_turn
        rts

return_to_turn:
        bra.w   finish_turn
