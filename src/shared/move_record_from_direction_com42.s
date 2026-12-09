; Update a record grid position from a direction input.
; COM_42.P [0x83B8,0x84F8); 320 bytes in 3 overlays.
; A0 is the active record. Select one of four direction entries using
; the direction byte at $FFB9F8, then check the proposed X/Y at +$75/+$76.
; On success the routine consumes the caller return PC and publishes a
; continuation; it records recent positions in two ring buffers. The
; matched task-yield helper is called at +$84AA. Bounds and helper effects
; are not established; code and data outside this range remain separate.

        org     $00ff83b8

direction_bits              equ     $00ffb9f8
direction_table              equ     $00ff851a
saved_grid_x                 equ     $00ffc4ce
saved_grid_y                 equ     $00ffc4cf
restore_position_flag        equ     $00ffc702
pending_step_flag            equ     $00ffc772
saved_motion_x               equ     $00ffc6f8
saved_motion_y               equ     $00ffc6fa
position_ring_index          equ     $00ffc570
position_ring                equ     $00ffc572
direction_ring               equ     $00ffc672
published_grid_x             equ     $00ffc6ee
published_grid_y             equ     $00ffc6ef
check_candidate_cell         equ     $00ff85a2
service_move_attempt         equ     $00ff389a
handle_pending_step          equ     $00ff84f8
timed_step_helper            equ     $00ff36d6
prepare_step_helper          equ     $00ff3708
update_step_helper           equ     $00ff476e
yield_task                   equ     $00ff36ee
step_continuation            equ     $00ff82b2

move_record_from_direction_com42:
        ; Choose the first set direction bit; return if no bit is set.
        clr.w     d2
        move.b    direction_bits.l,d0
        btst    #$0,d0
        bne.b     .direction_selected
        addq.w    #$1,d2
        btst    #$1,d0
        bne.b     .direction_selected
        addq.w    #$1,d2
        btst    #$2,d0
        bne.b     .direction_selected
        addq.w    #$1,d2
        btst    #$3,d0
        bne.b     .direction_selected
        rts
.direction_selected:
        ; Load the selected motion parameters and test the proposed grid cell.
        lsl.w     #$2,d2
        move.w    d2,d3
        lsl.w     #$1,d2
        add.w     d3,d2
        lea.l     direction_table.l,a2
        move.b    (a2,d2.w),$30(a0)
        move.b    $1(a2,d2.w),$31(a0)
        move.l    $2(a2,d2.w),$12(a0)
        move.l    $6(a2,d2.w),$16(a0)
        move.b    $a(a2,d2.w),d0
        move.b    $b(a2,d2.w),d1
        add.b     $75(a0),d0
        add.b     $76(a0),d1
        move.b    $75(a0),saved_grid_x.l
        move.b    $76(a0),saved_grid_y.l
        bsr.w     check_candidate_cell
        bcc.b     .move_accepted
        bsr.w     service_move_attempt
        tst.w     pending_step_flag.l
        bne.w     handle_pending_step
        rts
.move_accepted:
        ; Consume the BSR continuation before committing the accepted move.
        movem.l   (a7)+,d2
        move.b    d0,$75(a0)
        move.b    d1,$76(a0)
        move.w    #$8,d0
        bsr.w     timed_step_helper
        cmpi.b    #$1,restore_position_flag.l
        beq.b     .restore_grid_position
        bsr.w     prepare_step_helper
        bsr.w     service_move_attempt
        move.w    $12(a0),saved_motion_x.l
        move.w    $16(a0),saved_motion_y.l
        bsr.w     update_step_helper
        ; Store the current position and direction in the ring buffers.
        move.w    position_ring_index.l,d0
        subq.w    #$1,d0
        andi.w    #$3f,d0
        move.w    d0,position_ring_index.l
        move.w    d0,d1
        lsl.w     #$2,d0
        lea.l     position_ring.l,a1
        lea.l     direction_ring.l,a2
        move.w    $a(a0),(a1,d0.w)
        move.w    $e(a0),$2(a1,d0.w)
        move.b    $30(a0),(a2,d1.w)
        bsr.w     yield_task
        move.b    $75(a0),published_grid_x.l
        move.b    $76(a0),published_grid_y.l
        move.l    #step_continuation,$2(a0)
        bra.w     .finish_step
.restore_grid_position:
        ; Restore the previous cell when the separate flag is set.
        move.b    saved_grid_x.l,$75(a0)
        move.b    saved_grid_y.l,$76(a0)
        clr.w     $24(a0)
        move.l    #step_continuation,$2(a0)
.finish_step:
        ; Resume the existing continuation after any pending handler.
        tst.w     pending_step_flag.l
        beq.w     step_continuation
        bsr.w     handle_pending_step
        bra.w     step_continuation

move_record_from_direction_com42_end:
        ifne    move_record_from_direction_com42_end-move_record_from_direction_com42-$140
        fail    "move_record_from_direction_com42 size changed"
        endif
