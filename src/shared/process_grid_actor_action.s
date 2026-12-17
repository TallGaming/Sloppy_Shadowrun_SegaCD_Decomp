; COM_23.P and COM_24.P. The record task at +$9466 installs this callback.
; A0 is the active actor. The scheduler resumes at the instruction after
; yield_actor. Action eleven uses the separate exit at +$A354.

        org     $00ff94ae

yield_actor             equ $00ff314a
refresh_actor           equ $00ff335a
clear_grid_cell         equ $00ff5ee6
occupy_grid_cell        equ $00ff5ef0
position_actor          equ $00ff5f2c
select_idle_frame       equ $00ff6018
update_grid_frame       equ $00ff6060
start_actor_sequence    equ $00ff60a2
run_action_four         equ $00ff962c
run_action_five         equ $00ff9686
try_actor_step          equ $00ff9744
start_action_three      equ $00ff99cc
run_action_seven        equ $00ffa022
primary_task            equ $00ff7df6
alternate_task          equ $00ff7eea
action_parameter        equ $00ffc3c4
saved_column            equ $00ffc3ce
saved_row               equ $00ffc3cf
pending_actors          equ $00ffc432
step_result             equ $00ffc446
active_column           equ $00ffc5ee
active_row              equ $00ffc5ef

process_grid_actor_action:
        tst.b   $7a(a0)
        bne.b   .refresh
        move.b  $75(a0),active_column.l
        move.b  $76(a0),active_row.l
.refresh:
        cmpi.b  #1,$7a(a0)
        clr.b   $7c(a0)
        bsr.w   refresh_actor
        bsr.w   yield_actor
        move.b  $7c(a0),d0
        cmpi.b  #1,d0
        beq.w   .step
        cmpi.b  #2,d0
        beq.w   .sequence
        cmpi.b  #3,d0
        beq.w   .begin_action
        cmpi.b  #4,d0
        beq.w   .four
        cmpi.b  #5,d0
        beq.w   .five
        cmpi.b  #6,d0
        beq.w   .frame
        cmpi.b  #7,d0
        beq.w   .seven
        cmpi.b  #11,d0
        beq.w   .restore_task
        tst.b   $74(a0)
        beq.b   .idle
        tst.b   $73(a0)
        beq.b   .idle
        rts

.idle:
        bset    #5,7(a0)
        move.b  #4,$3c(a0)
        bsr.w   select_idle_frame
        bsr.w   yield_actor
        move.b  $33(a0),9(a0)
        bsr.w   refresh_actor
        subq.w  #1,pending_actors.l
        bsr.w   yield_actor
        clr.b   $7c(a0)
        rts

        ; Temporarily vacate the cell. Restore both coordinates on failure.
.step:
        move.b  $75(a0),saved_column.l
        move.b  $76(a0),saved_row.l
        bsr.w   clear_grid_cell
        clr.w   step_result.l
        bsr.w   try_actor_step
        tst.w   step_result.l
        beq.b   .place
        move.b  saved_column.l,$75(a0)
        move.b  saved_row.l,$76(a0)
        bsr.w   position_actor
.place:
        bsr.w   occupy_grid_cell
        move.b  $31(a0),d0
        addq.b  #1,d0
        move.b  d0,9(a0)
        bra.w   process_grid_actor_action

.sequence:
        bsr.w   start_actor_sequence
        bsr.w   yield_actor
        tst.b   $2c(a0)
        beq.b   .clear
        rts
.clear:
        clr.b   $7c(a0)
        bra.w   process_grid_actor_action

.begin_action:
        clr.w   step_result.l
        clr.w   action_parameter.l
        clr.w   $2c(a0)
        bsr.w   start_action_three
        bsr.w   yield_actor
        tst.b   $2c(a0)
        beq.b   .finish
        rts
.finish:
        move.b  #$ff,$2d(a0)
        bsr.w   yield_actor
        clr.w   $2c(a0)
        bra.w   process_grid_actor_action

.four:
        bsr.w   run_action_four
        bra.w   process_grid_actor_action
.five:
        bsr.w   run_action_five
        bra.w   process_grid_actor_action
.seven:
        bsr.w   run_action_seven
        bra.w   process_grid_actor_action

        ; Each even direction code selects a group of three frames.
.frame:
        move.b  $30(a0),d0
        andi.b  #$fe,d0
        move.b  d0,$30(a0)
        move.b  d0,d1
        lsr.b   #1,d1
        add.b   d1,d0
        move.b  d0,$31(a0)
        addq.b  #1,d0
        move.b  d0,9(a0)
        clr.b   $3c(a0)
        bsr.w   update_grid_frame
        bra.w   process_grid_actor_action

        ; Reserve the intervening routines. Only declared code is inserted.
        ds.b    3368
.restore_task:
        clr.b   $7c(a0)
        tst.b   $7a(a0)
        beq.b   .primary
        move.l  #alternate_task,2(a0)
        rts
.primary:
        move.l  #primary_task,2(a0)
        rts
