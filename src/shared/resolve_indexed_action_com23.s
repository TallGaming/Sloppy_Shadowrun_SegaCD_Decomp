; Scene action slot 4 coordinates two actor records and confirms each displayed result.
; COM_23.P +$5024

        org     $00ff5024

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
display_value           equ     $00ffc3e2
next_value              equ     $00ffc3e4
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
prepare_indexed         equ     $00ff925e
prepare_choice          equ     $00ff5ddc
target_value            equ     $00ff92ba
indexed_counts          equ     $00ff9310
publish_choice          equ     $00ff92f0
target_counts           equ     $00ff9342
derive_level            equ     $00ff9376
indexed_value           equ     $00ff93da
actor_counts            equ     $00ff9400
draw_fields             equ     $00ff68de
derive_value            equ     $00ff9426
display_values          equ     $00ff6998

resolve_indexed_action_com23:
; Save the active record before asking the actor task to select a target.
        movea.l active_actor.l,a1
        move.w  active_id.l,d0
        move.l  a1,first_actor.l
        move.w  d0,first_id.l
        move.w  #1,action_mode.l
        bsr.w   prepare_indexed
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
        movea.l first_actor.l,a1
        move.b  #7,$7c(a1)
        bsr.w   yield_task
        movea.l first_actor.l,a1
        tst.b   $7c(a1)
        beq.b   .first_ready
        rts
.first_ready:
        bsr.w   prepare_roll
        bsr.w   yield_task
        movea.l first_actor.l,a1
        bsr.w   target_value
        bsr.w   indexed_counts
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

; The target response determines the first result display.
        bsr.w   advance_panel
        bsr.w   yield_task
        movea.l second_actor.l,a1
        bsr.w   publish_choice
        bsr.w   target_counts
        bsr.w   show_other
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
        move.w  current_count.l,other_count.l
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
        bsr.w   derive_level
        bsr.w   advance_panel
        bsr.w   yield_task
        bsr.w   second_result
        bsr.w   yield_task
        bsr.w   show_result
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .target_shown
        rts
.target_shown:
        bsr.w   yield_task
        bsr.w   read_input
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #6,d0
        bne.b   .target_confirmed
        rts
.target_confirmed:
        clr.b   $2d(a0)
        move.b  #$ff,$2c(a0)
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .target_closed
        rts
.target_closed:

; Calculate the acting record value and exchange roles before the second display.
        bsr.w   advance_panel
        bsr.w   yield_task
        movea.l first_actor.l,a1
        bsr.w   indexed_value
        bsr.w   actor_counts
        bsr.w   draw_fields
        bsr.w   yield_task
        movea.l first_actor.l,a1
        cmpi.b  #4,$7a(a1)
        bcc.b   .third_direct
        bsr.w   animate_value
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .third_save
        rts
.third_direct:
        bsr.w   count_results
.third_save:
        move.w  current_count.l,other_count.l
        bsr.w   yield_task
        bsr.w   show_count
        bsr.w   yield_task
        bsr.w   read_input
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #6,d0
        bne.b   .third_confirmed
        rts
.third_confirmed:
        clr.b   $2d(a0)
        bsr.w   derive_value
        bsr.w   advance_panel
        bsr.w   yield_task
        bsr.w   display_values
        bsr.w   yield_task
        move.w  next_value.l,d0
        move.w  d0,display_value.l
        move.w  first_id.l,d0
        move.w  second_id.l,d1
        move.w  d0,second_id.l
        move.w  d1,first_id.l
        movea.l first_actor.l,a2
        movea.l second_actor.l,a3
        move.l  a2,second_actor.l
        move.l  a3,first_actor.l
        bsr.w   show_result
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .exchange_shown
        rts
.exchange_shown:
        bsr.w   yield_task
        bsr.w   read_input
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #6,d0
        bne.b   .exchange_confirmed
        rts
.exchange_confirmed:
        clr.b   $2d(a0)
        move.b  #$ff,$2c(a0)
        bsr.w   yield_task
        tst.b   $2c(a0)
        beq.b   .exchange_closed
        rts
.exchange_closed:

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
