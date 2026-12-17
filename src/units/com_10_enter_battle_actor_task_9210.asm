; Update the actor display and dispatch pending battle requests.
; COM_10.P [$9210,$93D8). The scheduler enters at +$9210.

        org      $00ff9210

choice_state                   equ     $0021abe4
saved_cell                     equ     $0021abee
active_slots                   equ     $0021ac10
request_flags                  equ     $0021ac40
request_mask                   equ     $0021ac41
yield_record                   equ     $00ff3cea
refresh_record                 equ     $00ff3efa
release_actor_cell             equ     $00ff4e54
occupy_grid_cell               equ     $00ff4e6a
position_actor                 equ     $00ff4eac
select_actor_frame             equ     $00ff4f7c
read_frame_stride              equ     $00ff4fca
update_facing                  equ     $00ff4ff4
start_actor_panel              equ     $00ff5012
wait_display_change            equ     $00ff93d8
choose_display_phase           equ     $00ff9492
poll_grid_input                equ     $00ff95b6
start_grid_choice              equ     $00ff980e
wait_phase_one                 equ     $00ff9f06
dispatch_state_value           equ     $00ffa45c
active_cell                    equ     $00ffbfe4
display_mode                   equ     $00ffc04c
cancelled                      equ     $00ffce5a

enter_party_actor:
        ; Occupy the cell only on entry. Resume at the style selection.
        bsr.w    occupy_grid_cell

restart_party_actor:
        ; Choose the style for the first four actor classes.
        cmpi.b   #$4,$44(a0)
        bcc.b    .clear_request
        move.b   #$69,d0
        cmpi.b   #$1,display_mode.l
        beq.b    .first_mode
        move.b   #$69,d0
        cmpi.b   #$2,display_mode.l
        beq.b    .apply_style
        move.b   #$6f,d0
        cmpi.b   #$3,display_mode.l
        beq.b    .apply_style
        cmpi.b   #$2,$44(a0)
        bne.b    .apply_style
        move.b   #$7f,d0
        bra.b    .apply_style

.first_mode:
        cmpi.b   #$2,$44(a0)
        bne.b    .apply_style
        move.b   #$79,d0

.apply_style:
        move.b   d0,$46(a0)

.clear_request:
        clr.b    $7c(a0)
        tst.b    $40(a0)
        bne.b    .refresh
        move.w   $42(a0),active_cell.l

.refresh:
        bsr.w    refresh_record
        bsr.w    yield_record

        ; The scheduler visits this entry with a request in byte $7C.
.dispatch:
        lea      restart_party_actor.l,a2
        move.b   $7c(a0),d0
        cmpi.b   #$1,d0
        beq.w    .move_actor
        cmpi.b   #$2,d0
        beq.w    .open_panel
        cmpi.b   #$3,d0
        beq.w    .start_choice
        cmpi.b   #$4,d0
        beq.w    .phase_two
        cmpi.b   #$5,d0
        beq.w    .select_phase
        cmpi.b   #$6,d0
        beq.w    .reset_facing
        cmpi.b   #$7,d0
        beq.w    .phase_one
        cmpi.b   #$c,d0
        beq.w    dispatch_state_value
        cmpi.b   #$d,d0
        beq.w    .load_flags
        rts

        ; Request thirteen checks both flags before retiring the actor.
.load_flags:
        clr.b    $7c(a0)
        move.b   request_flags.l,$78(a0)
        move.b   request_mask.l,$79(a0)
        tst.b    $79(a0)
        beq.b    .retire_actor
        tst.b    $78(a0)
        beq.b    .retire_actor
        rts

.retire_actor:
        bset.b   #$5,$7(a0)
        move.b   #$4,$3c(a0)
        bsr.w    select_actor_frame
        bsr.w    yield_record
        move.b   $33(a0),$9(a0)
        bsr.w    refresh_record
        subq.w   #$1,active_slots.l
        bsr.w    yield_record
        clr.b    $7c(a0)
        rts

        ; Save the cell before removing the actor from the occupancy grid.
.move_actor:
        move.w   $42(a0),saved_cell.l
        bsr.w    release_actor_cell
        clr.w    cancelled.l
        bsr.w    poll_grid_input

        ; The observed input task restores this address on completion.
.check_cancel:
        tst.w    cancelled.l
        beq.b    .occupy_cell
        move.w   saved_cell.l,$42(a0)
        bsr.w    position_actor

.occupy_cell:
        bsr.w    occupy_grid_cell
        move.b   $31(a0),d0
        addq.b   #$1,d0
        move.b   d0,$9(a0)
        bra.w    restart_party_actor

        ; Wait for the child panel to clear the parent flag.
.open_panel:
        bsr.w    start_actor_panel
        bsr.w    yield_record
        tst.b    $2c(a0)
        beq.b    .panel_done
        rts

.panel_done:
        clr.b    $7c(a0)
        bra.w    restart_party_actor

        ; The grid choice task uses the same parent flag.
.start_choice:
        clr.w    cancelled.l
        clr.w    choice_state.l
        clr.w    $2c(a0)
        bsr.w    start_grid_choice
        bsr.w    yield_record
        tst.b    $2c(a0)
        beq.b    .choice_done
        rts

.choice_done:
        bsr.w    yield_record
        bra.w    restart_party_actor

.phase_two:
        bsr.w    wait_display_change
        bra.w    restart_party_actor

.select_phase:
        bsr.w    choose_display_phase
        bra.w    restart_party_actor

.phase_one:
        bsr.w    wait_phase_one
        bra.w    restart_party_actor

        ; Save the restart address from the dispatcher before the frame lookup uses A2.
.reset_facing:
        move.l   a2,$38(a0)
        move.w   #$100,$22(a0)
        andi.b   #$fe,$41(a0)
        clr.b    $3c(a0)
        bsr.w    read_frame_stride
        bsr.w    update_facing
        movea.l  $38(a0),a2
        jmp      (a2)
