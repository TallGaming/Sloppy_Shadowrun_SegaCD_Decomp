; Shadowrun Sega CD -- SRUN_A.P singleton record task setup at +0x2D04
;
; Canonical [0x2D04,0x2D38), 52 bytes; main-CPU base $FF0000.
; Direct BSRs +0x785A and +0xA398 lie in matched game record and script
; handlers. If the state word at $FFCFF2 is clear, register the adjacent
; callback and connect its record to the caller's A0 record and $FFC90A.
; A successful setup sets the state word to $FFFF. The callback and the
; allocator stay outside this unit; field meanings and runtime are unproven.

        org     $00ff2d04

singleton_state                equ     $00ffcff2
adjacent_callback              equ     $00ff2d38
register_record                equ     $00ff314e
record_data_area               equ     $00ffc90a

srun_a_record_singleton_task_setup_2d04:
        ; Leave an existing task alone.
        tst.w     singleton_state.l
        beq.b     srun_a_record_singleton_task_setup_allocate
        rts
srun_a_record_singleton_task_setup_allocate:
        ; Register the callback and return if allocation fails.
        lea.l     adjacent_callback.l,a1
        bsr.w     register_record
        bcc.b     srun_a_record_singleton_task_setup_allocated
        rts
srun_a_record_singleton_task_setup_allocated:
        ; Connect the task record to the caller and mark the task active.
        move.l    a0,$30(a1)
        move.w    #$100,$22(a1)
        move.l    #record_data_area,$34(a1)
        move.w    #$ffff,singleton_state.l
        rts

srun_a_record_singleton_task_setup_2d04_end:
        ifne    srun_a_record_singleton_task_setup_2d04_end-$00ff2d38
        fail    "SRUN_A singleton record task setup size changed"
        endif
