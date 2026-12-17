; Wait for both offsets to cancel before restoring the saved grid position.
; COM_11.P [$87f6,$884e)  |  88 bytes  |  entry evidence +$841a
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff87f6

saved_cell                     equ     $0021ad74
yield_record                   equ     $00ff3cea
start_record_centering         equ     $00ff4c60
reset_scene_input              equ     $00ff83e8
actor_cell                     equ     $00ffbfe4
scene_lock                     equ     $00ffc414
scene_mode                     equ     $00ffce74

restore_scene_grid_position_com11:
        ; Mode three branches here from the scene task. Center on the current cell first.
        move.b   #$ff,scene_lock.l
        move.w   actor_cell.l,$42(a0)
        movea.l  a0,a1
        bsr.w    start_record_centering
        bsr.w    yield_record
        move.l   $21adaa.l,d0
        add.l    $21adae.l,d0
        beq.b    .restore_position
        rts

        ; Center again on the saved cell and return to the input loop.
.restore_position:
        move.w   saved_cell.l,actor_cell.l
        move.w   saved_cell.l,$42(a0)
        movea.l  a0,a1
        bsr.w    start_record_centering
        bsr.w    yield_record
        clr.b    scene_lock.l
        move.w   #$1,scene_mode.l
        bra.w    reset_scene_input
