; Scene action slot 3 coordinates two actor records and confirms each displayed result.
; COM_23.P +$4CFE

        org     $00ff4cfe

active_actor            equ     $00ffc3b4
active_id               equ     $00ffc3b8
first_actor             equ     $00ffc3ba
first_id                equ     $00ffc3be
second_actor            equ     $00ffc3c0
second_id               equ     $00ffc3c4
action_mode             equ     $00ffc3c6
current_count           equ     $00ffc3d2
first_count             equ     $00ffc3d4
other_count             equ     $00ffc3d8
cancelled               equ     $00ffc446
buttons                 equ     $00ffb8f9
second_count            equ     $00ffc3d6
side                    equ     $00ffc438
yield_task              equ     $00ff314a
select_target           equ     $00ff5b1e
get_actor               equ     $00ff6df0
prepare_roll            equ     $00ff67f2
show_first              equ     $00ff68c2
animate_value           equ     $00ff6528
count_results           equ     $00ff6774
show_count              equ     $00ff6958
read_input              equ     $00ff16ea
queue_word              equ     $00ff36da
advance_panel           equ     $00ff688e
show_other              equ     $00ff68d0
second_result           equ     $00ff698a
show_result             equ     $00ff6bbe
return_to_scene         equ     $00ff481c
prepare_pair            equ     $00ff554e
prepare_fields          equ     $00ff9142
prepare_choice          equ     $00ff5ddc
action_total            equ     $00ff917a
current_counts          equ     $00ff91c4
show_target             equ     $00ff6916
actor_result            equ     $00ff919c
simple_counts           equ     $00ff91e6
derive_result           equ     $00ff920c
first_result            equ     $00ff6a0a

resolve_paired_action_com23:
; Save the active record before asking the actor task to select a target.
        movea.l active_actor.l,a1
        move.w  active_id.l,d0
        move.l  a1,first_actor.l
        move.w  d0,first_id.l
        move.w  #1,action_mode.l
        bsr.w   prepare_fields
        bsr.w   prepare_pair
        bsr.w   prepare_choice
        bsr.w   yield_task
        clr.w   cancelled.l
        movea.l active_actor.l,a1
        move.b  #3,$7c(a1)
        bsr.w   yield_task
        movea.l active_actor.l,a1
        tst.b   $7c(a1)
        beq.b   .actor_ready
        rts
.actor_ready:
        bsr.w   select_target
        bsr.w   yield_task
        tst.w   cancelled.l
        bne.w   .done
        move.w  second_id.l,d0
        bsr.w   get_actor
        move.l  d0,second_actor.l

; Values below slot four use the animated count. Other records count directly.
        clr.b   side.l
        movea.l first_actor.l,a1
        move.b  #5,$7c(a1)
        bsr.w   yield_task
        movea.l first_actor.l,a1
        tst.b   $7c(a1)
        beq.b   .first_ready
        rts
.first_ready:
        bsr.w   prepare_roll
        bsr.w   yield_task
        movea.l first_actor.l,a1
        bsr.w   action_total
        bsr.w   current_counts
        bsr.w   show_first
        bsr.w   yield_task
        movea.l first_actor.l,a1
        cmpi.b  #4,$7a(a1)
        bcc.b   .first_direct
        bsr.w   animate_value
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .first_save
        rts
.first_direct:
        bsr.w   count_results
.first_save:
        move.w  current_count.l,first_count.l
        bsr.w   yield_task
        bsr.w   show_count
        bsr.w   yield_task
        bsr.w   read_input
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #6,d0
        bne.b   .first_confirmed
        rts
.first_confirmed:
        clr.b   $2d(a0)

; Repeat for the other actor and store the second count separately.
        move.w  #$8103,d0
        bsr.w   queue_word
        move.b  #1,side.l
        movea.l second_actor.l,a1
        move.b  #5,$7c(a1)
        bsr.w   yield_task
        movea.l second_actor.l,a1
        tst.b   $7c(a1)
        beq.b   .second_ready
        rts
.second_ready:
        bsr.w   prepare_roll
        bsr.w   yield_task
        movea.l second_actor.l,a1
        bsr.w   action_total
        bsr.w   current_counts
        bsr.w   advance_panel
        bsr.w   yield_task
        bsr.w   show_target
        bsr.w   yield_task
        movea.l second_actor.l,a1
        cmpi.b  #4,$7a(a1)
        bcc.b   .second_direct
        bsr.w   animate_value
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .second_save
        rts
.second_direct:
        bsr.w   count_results
.second_save:
        move.w  current_count.l,second_count.l
        bsr.w   yield_task
        bsr.w   show_count
        bsr.w   yield_task
        bsr.w   read_input
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #6,d0
        bne.b   .second_confirmed
        rts
.second_confirmed:
        clr.b   $2d(a0)

; Order both records and their counts with the higher count first.
        move.w  first_count.l,d0
        cmp.w   second_count.l,d0
        bcc.w   .ordered
        move.w  first_id.l,d0
        move.w  second_id.l,d1
        move.w  d1,first_id.l
        move.w  d0,second_id.l
        movea.l first_actor.l,a2
        movea.l second_actor.l,a3
        move.l  a3,first_actor.l
        move.l  a2,second_actor.l
        move.w  first_count.l,d0
        move.w  second_count.l,d1
        move.w  d1,first_count.l
        move.w  d0,second_count.l
.ordered:
        bsr.w   advance_panel
        bsr.w   yield_task
        movea.l second_actor.l,a1
        bsr.w   actor_result
        bsr.w   simple_counts
        bsr.w   show_other
        bsr.w   yield_task
        movea.l second_actor.l,a1
        cmpi.b  #4,$7a(a1)
        bcc.b   .other_direct
        bsr.w   animate_value
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .other_save
        rts
.other_direct:
        bsr.w   count_results
.other_save:
        move.w  current_count.l,other_count.l
        bsr.w   yield_task
        bsr.w   show_count
        bsr.w   yield_task
        bsr.w   read_input
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #6,d0
        bne.b   .other_confirmed
        rts
.other_confirmed:
        clr.b   $2d(a0)

; Use the original actor ID to select the result display.
        bsr.w   derive_result
        bsr.w   advance_panel
        bsr.w   yield_task
        move.w  active_id.l,d0
        cmp.w   first_id.l,d0
        beq.b   .original
        bsr.w   first_result
        bra.w   .display
.original:
        bsr.w   second_result
.display:
        bsr.w   yield_task
        bsr.w   show_result
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .pair_shown
        rts
.pair_shown:
        bsr.w   yield_task
        bsr.w   read_input
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #6,d0
        bne.b   .pair_confirmed
        rts
.pair_confirmed:
        clr.b   $2d(a0)
        move.b  #$ff,$2c(a0)
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .pair_closed
        rts
.pair_closed:

; Request phase six for both actors and wait for both phase bytes to clear.
        move.w  #$8103,d0
        bsr.w   queue_word
        bsr.w   yield_task
        movea.l first_actor.l,a1
        move.b  #6,$7c(a1)
        movea.l second_actor.l,a1
        move.b  #6,$7c(a1)
        bsr.w   yield_task
        movea.l first_actor.l,a1
        movea.l second_actor.l,a2
        move.b  $7c(a1),d0
        or.b    $7c(a2),d0
        beq.b   .done
        rts
.done:
        bra.w   return_to_scene
