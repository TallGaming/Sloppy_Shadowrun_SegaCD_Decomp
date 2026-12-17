; Compare the two action results and display the outcome.
; COM_11 only. The action selector reached this entry in the victory replay.

        org     $00ff45de

capture_selected_pair      equ     $00ff5784
action_mode                equ     $0021abe6
second_turn                equ     $0021ac17
first_actor                equ     $0021abda
select_record_action       equ     $00ff57dc
second_id                  equ     $0021abe4
yield_record               equ     $00ff3cea
read_record_value          equ     $00ff585e
current_result             equ     $0021abf2
first_result               equ     $0021abf4
second_actor               equ     $0021abde
second_result              equ     $0021abf6
queue_command              equ     $00ff2f94
first_id                   equ     $0021abe2
show_record_sequence       equ     $00ff5954
advance_selection_panel    equ     $00ff5a94
resume_action_display      equ     $00ff5b60
finish_action              equ     $00ff40e4
finish_single_action       equ     $00ff45be

resolve_opposed_action:
        ; Save the selected pair and let the first actor choose an action.
        bsr.w    capture_selected_pair
        move.w   #$1,action_mode.l
        clr.b    second_turn.l
        movea.l  first_actor.l,a1
        bsr.w    select_record_action
        move.w   second_id.l,d0
        beq.w    no_opponent
        ; Phase five requests a result. Resume when the actor clears its phase.
        movea.l  first_actor.l,a1
        move.b   #$5,$7c(a1)
        bsr.w    yield_record
        movea.l  first_actor.l,a1
        tst.b    $7c(a1)
        beq.b    read_first_result
        rts

read_first_result:
        movea.l  first_actor.l,a1
        bsr.w    read_record_value
        move.w   current_result.l,first_result.l
        ; Bit five suppresses the second roll. Use zero in that case.
        movea.l  second_actor.l,a2
        btst     #$5,$7(a2)
        beq.b    request_second_result
        clr.w    second_result.l
        bra.b    compare_results

request_second_result:
        move.b   #$1,second_turn.l
        movea.l  second_actor.l,a1
        move.b   #$5,$7c(a1)
        bsr.w    yield_record
        movea.l  second_actor.l,a1
        tst.b    $7c(a1)
        beq.b    read_second_result
        rts

read_second_result:
        movea.l  second_actor.l,a1
        bsr.w    read_record_value
        move.w   current_result.l,second_result.l

compare_results:
        clr.b    second_turn.l
        move.w   first_result.l,d0
        cmp.w    second_result.l,d0
        bcc.w    keep_order
        move.w   #$2a,d0
        bsr.w    queue_command
        move.b   #$1,second_turn.l
        ; Keep the IDs, actor pointers and results in the same order.
        move.w   first_id.l,d0
        move.w   second_id.l,d1
        move.w   d1,first_id.l
        move.w   d0,second_id.l
        movea.l  first_actor.l,a2
        movea.l  second_actor.l,a3
        move.l   a3,first_actor.l
        move.l   a2,second_actor.l
        move.w   first_result.l,d0
        move.w   second_result.l,d1
        move.w   d1,first_result.l
        move.w   d0,second_result.l
        bra.b    show_outcome

keep_order:
        move.w   #$2a,d0
        bsr.w    queue_command

show_outcome:
        bsr.w    yield_record
        movea.l  second_actor.l,a1
        bsr.w    show_record_sequence
        bsr.w    advance_selection_panel
        bsr.w    yield_record
        bsr.w    resume_action_display
        ; Request phase six on both actors and wait for both to finish.
        movea.l  first_actor.l,a1
        move.b   #$6,$7c(a1)
        movea.l  second_actor.l,a1
        move.b   #$6,$7c(a1)
        bsr.w    yield_record
        movea.l  first_actor.l,a1
        movea.l  second_actor.l,a2
        move.b   $7c(a1),d0
        or.b     $7c(a2),d0
        beq.w    finish_action
        rts

no_opponent:
        bra.w    finish_single_action
