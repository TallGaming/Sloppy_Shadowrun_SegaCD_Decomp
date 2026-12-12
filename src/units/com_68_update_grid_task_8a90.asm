; Both matched cell constructors register this grid callback. State 5 can restart it one call before the entry.
; COM_68.P +$8A90

        org     $00ff8a8c

wait_task               equ     $00ff3f1e
grid_state              equ     $00ffcebe
slot_positions          equ     $0021ad74
pending_steps           equ     $0021ad7e
find_slot               equ     $00ff8af4
advance_grid            equ     $00ff8b70
apply_position          equ     $00ff51d8
finish_step             equ     $00ff517c
next_task               equ     $00ff926a

restart_grid:
        bsr.w   wait_task
com_68_update_grid_task_8a90:
        cmpi.b  #2,grid_state.l
        beq.b   load_position
        cmpi.b  #3,grid_state.l
        beq.w   advance_once
        cmpi.b  #5,grid_state.l
        beq.w   repeat_step
        bsr.w   advance_grid
        rts

load_position:
        bsr.w   find_slot
        lsl.w   #1,d5
        lea     slot_positions.l,a5
        move.b  (a5,d5.w),$41(a0)
        move.b  1(a5,d5.w),$42(a0)
        bsr.w   apply_position
        rts

; Each pending step remains counted while the record flag is clear.
repeat_step:
        addq.w  #1,pending_steps.l
        bsr.w   wait_task
        bsr.w   advance_grid
        tst.b   $2c(a0)
        bne.b   .restart
        rts
.restart:
        subq.w  #1,pending_steps.l
        bra.b   restart_grid

        ds.b    28      ; The matched slot search at +$8AF4 is separate.
advance_once:
        addq.w  #1,pending_steps.l
        bsr.w   wait_task
        bsr.w   advance_grid
        tst.b   $2c(a0)
        bne.b   .complete
        rts
.complete:
        subq.w  #1,pending_steps.l
        bsr.w   finish_step
        move.l  #next_task,2(a0)
        rts
