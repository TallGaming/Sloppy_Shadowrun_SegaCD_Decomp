; Select phase one or three from the actor fields and wait for completion.
; COM_11.P [$9492,$9548)  |  182 bytes  |  entry evidence +$93a6
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff9492

default_frame                  equ     $0021ac12
yield_record                   equ     $00ff3cea
tick_record_frame              equ     $00ff3e98
set_actor_frame                equ     $00ff4f7c
queue_request_byte             equ     $00ff8f96
configure_actor_frame          equ     $00ff9548

choose_actor_display_phase_com11:
        movem.l  (a7)+,d0
        move.l   d0,$38(a0)

        ; Copy the longword at the phase test into the record exactly as stored.
        move.l   .test_actor.l,$2(a0)

.test_actor:
        cmpi.b   #$0,$40(a0)
        bne.b    .phase_three
        cmpi.b   #$3,$5b(a0)
        beq.w    .phase_one
        cmpi.b   #$2,$5b(a0)
        beq.w    .phase_one

.phase_three:
        move.b   #$3,$3c(a0)
        bsr.w    set_actor_frame
        bsr.w    yield_record
        bsr.w    configure_actor_frame
        move.b   #$38,d0
        bsr.w    queue_request_byte
        bsr.w    yield_record
        bsr.w    tick_record_frame
        bcs.b    .finish_three
        rts

.finish_three:
        move.l   default_frame.l,$34(a0)
        move.w   #$100,$22(a0)
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)

        ; Actor types two and three can take the alternate display path.
.phase_one:
        move.b   #$1,$3c(a0)
        bsr.w    set_actor_frame
        bsr.w    yield_record
        bsr.w    configure_actor_frame
        move.w   #$100,$22(a0)
        move.l   #$ff95aa,$34(a0)
        move.b   #$2a,d0
        bsr.w    queue_request_byte
        bsr.w    yield_record
        bsr.w    tick_record_frame
        bcs.b    .finish_one
        rts

.finish_one:
        move.l   default_frame.l,$34(a0)
        move.w   #$100,$22(a0)
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)
