; Run phase one, issue the completion cue and restore the saved caller.
; COM_11.P [$9f06,$9f58)  |  82 bytes  |  entry evidence +$93ae
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff9f06

default_frame                  equ     $0021ac12
yield_record                   equ     $00ff3cea
tick_record_frame              equ     $00ff3e98
set_actor_frame                equ     $00ff4f7c
queue_request_byte             equ     $00ff8f96
setup_direction_frame          equ     $00ff9f58

wait_actor_phase_one_com11:
        movem.l  (a7)+,d0
        move.l   d0,$38(a0)

        ; Copy the longword at the phase code address, preserving absolute addressing.
        move.l   .phase_one.l,$2(a0)

.phase_one:
        move.b   #$1,$3c(a0)
        bsr.w    set_actor_frame
        bsr.w    yield_record
        bsr.w    yield_record
        bsr.w    setup_direction_frame
        bsr.w    yield_record
        bsr.w    tick_record_frame
        bcs.b    .restore_caller
        rts

.restore_caller:
        move.b   #$32,d0
        bsr.w    queue_request_byte
        move.l   default_frame.l,$34(a0)
        move.w   #$100,$22(a0)
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)
