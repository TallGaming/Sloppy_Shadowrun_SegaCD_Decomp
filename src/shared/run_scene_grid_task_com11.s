; Poll direction input, attempt a grid step and select the next scene script.
; COM_11.P [$83d6,$86d8)  |  770 bytes  |  entry evidence +$832a
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff83d6

scroll_x                       equ     $0021abd0
scroll_y                       equ     $0021abd2
step_count                     equ     $0021ac3e
event_interval                 equ     $0021ac42
event_progress                 equ     $0021ac44
interval_event                 equ     $0021ac46
call_view_vector               equ     $00ff3b2e
set_record_delay               equ     $00ff3cd2
yield_record                   equ     $00ff3cea
clear_scene_actor_slots        equ     $00ff8138
saved_cursor                   equ     $00ff8170
load_scene_descriptor          equ     $00ff81e4
direction_table                equ     $00ff86d8
set_scene_step_velocity        equ     $00ff86e8
check_scene_scroll_threshold   equ     $00ff8726
assign_directional_cells       equ     $00ff879e
restore_scene_grid_position    equ     $00ff87f6
start_party_phase              equ     $00ff884e
dispatch_scene_callback        equ     $00ff8a1c
build_directional_cells        equ     $00ff8d32
test_scene_destination         equ     $00ff8da4
lookup_slot                    equ     $00ff8e84
event_choices                  equ     $00ffbede
event_id                       equ     $00ffbfe2
actor_cell                     equ     $00ffbfe4
actor_facing                   equ     $00ffc01e
direction_input                equ     $00ffc3f8
button_input                   equ     $00ffc3f9
script_cursor                  equ     $00ffc40c
scene_lock                     equ     $00ffc414
scene_mode                     equ     $00ffce74
event_pending                  equ     $00ffcf62
script_table_offset            equ     $00ffcfc4
step_speed                     equ     $00ffcff6

run_scene_grid_task_com11:
        ; Command $38 selects the setup at +$8320. A0 holds the scene task.
        bsr.w    yield_record
        clr.b    scene_lock.l
        move.w   #$1,scene_mode.l

.clear_input:
        clr.b    $2d(a0)
        move.l   #.poll_mode,$2(a0)

        ; The scheduler returns here while scene input is pending.
.poll_mode:
        tst.w    event_pending.l
        bne.b    .dispatch_mode
        tst.w    scene_mode.l
        beq.w    .check_interaction

.dispatch_mode:
        cmpi.w   #$2,scene_mode.l
        beq.w    start_party_phase
        cmpi.w   #$3,scene_mode.l
        beq.w    restore_scene_grid_position
        cmpi.w   #$4,scene_mode.l
        beq.w    .enter_scene
        cmpi.b   #$1,$ffcfdc.l
        beq.w    dispatch_scene_callback
        cmpi.w   #$1,scene_mode.l
        rts

        ; Combine the current buttons with those saved during movement.
.check_interaction:
        move.b   button_input.l,d0
        or.b     $2d(a0),d0
        btst     #$6,d0
        beq.b    .read_direction
        cmpi.b   #$6,actor_facing.l
        bne.b    .read_direction
        cmpi.w   #$60,event_id.l
        bcs.b    .read_direction
        cmpi.w   #$80,event_id.l
        bcs.w    .start_interaction

.read_direction:
        clr.w    d2
        move.b   direction_input.l,d0
        btst     #$0,d0
        bne.b    .try_step
        addq.w   #$1,d2
        btst     #$1,d0
        bne.b    .try_step
        addq.w   #$1,d2
        btst     #$2,d0
        bne.b    .try_step
        addq.w   #$1,d2
        btst     #$3,d0
        bne.b    .try_step
        tst.b    $ffcf5c.l
        bne.b    .wait_input
        move.b   button_input.l,d0
        or.b     $2d(a0),d0
        btst     #$5,d0
        bne.w    .run_subscript

.wait_input:
        clr.b    $2d(a0)
        move.l   #.poll_mode,$2(a0)
        rts

        ; Each direction occupies four bytes. The last two are cell deltas.
.try_step:
        lsl.w    #$2,d2
        lea      direction_table.l,a2
        move.b   0(a2,d2.w),$41(a0)
        move.b   $1(a2,d2.w),$31(a0)
        move.b   $2(a2,d2.w),d0
        move.b   $3(a2,d2.w),d1
        add.b    $42(a0),d0
        add.b    $43(a0),d1
        move.b   $41(a0),actor_facing.l
        bsr.w    set_scene_step_velocity
        bsr.w    test_scene_destination
        bcs.w    .check_step_limit

        ; Commit the destination only after the carry test.
        addq.w   #$1,step_count.l
        move.b   d0,$42(a0)
        move.b   d1,$43(a0)
        move.b   d0,actor_cell.l
        move.b   d1,$ffbfe5.l
        bsr.w    build_directional_cells
        bsr.w    check_scene_scroll_threshold
        moveq    #$10,d0
        divu.w   step_speed.l,d0
        bsr.w    set_record_delay
        tst.b    $2c(a0)
        beq.b    .latch_buttons
        move.w   $12(a0),scroll_x.l
        move.w   $16(a0),scroll_y.l
        bsr.w    call_view_vector

.latch_buttons:
        move.b   button_input.l,$2d(a0)
        bsr.w    yield_record
        addq.w   #$1,event_progress.l

        ; Check the step counter before consuming the destination event.
.check_step_limit:
        move.w   event_interval.l,d0
        beq.w    .check_event
        cmp.w    event_progress.l,d0
        bne.b    .check_event
        move.w   interval_event.l,d1
        move.b   #$1,event_pending.l
        bra.w    .lookup_script

.check_event:
        tst.b    event_pending.l
        beq.w    .clear_input
        move.w   event_id.l,d1
        cmpi.w   #$20,d1
        bcs.w    .actor_event
        cmpi.w   #$80,d1
        bcc.w    .enter_scene
        bra.b    .lookup_script

.actor_event:
        move.w   d1,d0
        bsr.w    lookup_slot
        move.b   $76(a1),d1
        beq.b    .clear_actor_id
        move.b   #$e,$7c(a1)

.clear_actor_id:
        clr.w    event_id.l
        bra.w    .lookup_script

.start_interaction:
        move.w   #$1,event_pending.l
        move.w   event_id.l,d1

        ; Resolve two word offsets relative to the Word RAM image.
.lookup_script:
        clr.l    d0
        move.w   script_table_offset.l,d0
        addi.l   #$210000,d0
        movea.l  d0,a1
        move.w   d1,d2
        lsl.w    #$1,d2
        move.w   0(a1,d2.w),d0
        beq.w    .cancel_event
        andi.l   #$ffff,d0
        addi.l   #$210000,d0
        movea.l  d0,a1
        lea      event_choices.l,a2
        clr.w    d0
        move.b   0(a2,d1.w),d0
        cmpi.b   #$ff,d0
        beq.b    .cancel_event
        lsl.w    #$1,d0
        move.w   0(a1,d0.w),d1
        andi.l   #$ffff,d1
        addi.l   #$210000,d1
        move.l   d1,script_cursor.l
        bra.w    .clear_input

.cancel_event:
        clr.w    event_pending.l
        bra.w    .clear_input

        ; Save the running script while the requested script owns the cursor.
.run_subscript:
        move.b   #$1,event_pending.l
        move.l   script_cursor.l,saved_cursor.l
        move.l   $21ad54.l,script_cursor.l
        bsr.w    yield_record
        tst.b    event_pending.l
        beq.b    .restore_script
        rts

.restore_script:
        move.l   saved_cursor.l,script_cursor.l
        bra.w    .clear_input

        ; Remove transient actors before loading the next descriptor.
.enter_scene:
        andi.b   #$bf,$ffc3e1.l
        move.b   #$ff,scene_lock.l
        bsr.w    yield_record
        bsr.w    clear_scene_actor_slots
        move.w   event_id.l,d0
        subi.w   #$80,d0
        movem.l  a0,-(a7)
        bsr.w    load_scene_descriptor
        movem.l  (a7)+,a0
        move.l   a3,$3c(a0)
        clr.w    $ffce6e.l
        clr.w    event_pending.l
        bsr.w    assign_directional_cells
        bsr.w    yield_record
        clr.w    event_pending.l
        clr.w    scene_mode.l
        clr.b    scene_lock.l

        ; The first descriptor byte controls input and the next scene mode.
        movea.l  $3c(a0),a3
        move.b   (a3),d0
        btst     #$0,d0
        bne.b    .check_mode_flag
        ori.b    #$40,$ffc3e1.l

.check_mode_flag:
        btst     #$1,d0
        beq.b    .resume_scene
        move.w   #$1,scene_mode.l

.resume_scene:
        bra.w    .clear_input
