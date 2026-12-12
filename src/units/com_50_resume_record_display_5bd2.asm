; COM_50.P +$5BD2 | 1 mapped copy.
; Save the caller PC at +$38. The alternate entry keeps the saved PC.
; Wait for input bit 6 and check the display record before releasing
; byte +$2D. Restore the task PC at +2 before the final jump.

        org     $00ff5bd2

start_action             equ     $00ff1472
queue_word               equ     $00ff2f94
wait_tick                equ     $00ff3d3a
input_edges              equ     $00ffc3f9
display_table            equ     $00ffce86

resume_record_display:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)

poll_record:
        bsr.w   start_action
        bsr.w   wait_tick
        move.b  input_edges.l,d0
        btst.l  #$6,d0
        bne.b   input_ready
        rts

input_ready:
        move.w  #$a0,d0
        movea.l display_table.l,a3
        movea.l 0(a3,d0.w),a3
        tst.w   $4(a3)
        beq.b   resume_task
        lsr.w   #$2,d0
        bsr.w   queue_word

resume_task:
        clr.b   $2d(a0)
        movea.l $38(a0),a2
        move.l  a2,$2(a0)
        jmp     (a2)
