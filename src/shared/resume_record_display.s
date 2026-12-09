; Resume a selected-record display task after its input condition.
; COM_10.P [0x5B82,0x5BC8), 70 bytes in 30 overlays.
; A0 is the task record. Entry +$00 consumes the BSR return PC into
; A0+$38. Entry +$08 is also reached by mapped branches and expects that
; saved continuation already to be valid. The helpers at -$4710 and
; -$1E98 run before testing input bit 6 at $FFC3F9. If the bit is clear,
; the function returns. Otherwise it tests display record word +$04 and
; may call entry-$2BEE, clears task byte +$2D, publishes A0+$38 at A0+$02,
; and jumps to that saved PC. The final indirect target depends on the task.
; D0, A2, A3 and condition codes can change; helper effects are unknown.

        org     $00ff5b82

input_flags             equ     $00ffc3f9
display_pointer_table   equ     $00ffce86

resume_record_display:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)

        ; Alternate entry +$08: use the continuation already saved in A0.
resume_record_display_poll:
        bsr.w   resume_record_display-$4710
        bsr.w   resume_record_display-$1e98
        move.b  input_flags.l,d0
        btst    #6,d0
        bne.b   .input_ready
        rts
.input_ready:
        move.w  #$00a0,d0
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        tst.w   $04(a3)
        beq.b   .continue_task
        lsr.w   #2,d0
        bsr.w   resume_record_display-$2bee
.continue_task:
        clr.b   $2d(a0)
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

resume_record_display_end:
        ifne    resume_record_display_end-resume_record_display-$46
        fail    "record display continuation size changed"
        endif
