; Process the display record and restore the task continuation.
; COM_68.P [$5e9a,$5ee0)  |  70 bytes  |  entry evidence +$4c2c

        org      $00ff5e9a

start_action_record            equ     $00ff14b0
append_queue_word              equ     $00ff31e8
yield_record                   equ     $00ff3f1e
button_edges                   equ     $00ffc3f9
display_table                  equ     $00ffce86

resume_actor_display_com68:
        movem.l  (a7)+,d0
        move.l   d0,$38(a0)

        ; Other display paths enter here with a saved continuation already installed.
.poll_display:
        bsr.w    start_action_record
        bsr.w    yield_record
        move.b   button_edges.l,d0
        btst     #$6,d0
        bne.b    .check_resource
        rts

        ; The descriptor at table offset $A0 controls the optional queue write.
.check_resource:
        move.w   #$a0,d0
        movea.l  display_table.l,a3
        movea.l  0(a3,d0.w),a3
        tst.w    $4(a3)
        beq.b    .resume_task
        lsr.w    #$2,d0
        bsr.w    append_queue_word

.resume_task:
        clr.b    $2d(a0)
        movea.l  $38(a0),a2
        move.l   a2,$2(a0)
        jmp      (a2)
