; Shadowrun Sega CD -- run the selected record's value sequence
;
; COM_10.P [0x585E,0x58F0), 146 bytes, in 31 COM overlays.
; A0 is the task record, A1 is the selected record. Entry +$00 consumes
; the BSR return PC into A0+$38 and saves A1 at A0+$3C. Helpers can yield;
; a nonzero A0+$2C returns from this invocation with the continuation saved.
; The tail branch at +$84 transfers to the preserved dispatcher at +$32C.
; Entry +$88 resumes directly: it copies A0+$38 to A0+$02 and jumps there.
; The caller must supply a valid continuation in A0+$38 for either path.
; A1+$47 selects one display path. $FFBD30 and $21AC17 select other paths.
; D0, A1, A2 and condition codes can change; helper effects are not known.
; Calls relative to entry: +$3EA, +$3FE, -$1B74, +$92, +$C4, +$49C,
; +$4F0, -$3DA, -$166, +$63C and +$65A. Helpers remain preserved.

        org     $00ff585e

value_sequence_flag     equ     $00ffbd30
selected_value_mode     equ     $0021ac17

run_record_value_sequence:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  a1,$3c(a0)
        bsr.w   run_record_value_sequence+$3ea
        bsr.w   run_record_value_sequence+$3fe
        bsr.w   run_record_value_sequence-$1b74
        movea.l $3c(a0),a1
        bsr.w   run_record_value_sequence+$92
        bsr.w   run_record_value_sequence+$c4
        tst.w   value_sequence_flag.l
        bne.b   .alternate_sequence
        tst.b   selected_value_mode.l
        bne.b   .second_mode
        bsr.w   run_record_value_sequence+$49c
        bra.b   .mode_ready
.second_mode:
        bsr.w   run_record_value_sequence+$4f0
.mode_ready:
        bsr.w   run_record_value_sequence-$1b74
        movea.l $3c(a0),a1
        cmpi.b  #3,$47(a1)
        bne.b   .alternate_sequence
        bsr.w   run_record_value_sequence-$3da
        bsr.w   run_record_value_sequence-$1b74
        tst.b   $2c(a0)
        beq.b   .continue
        rts
.alternate_sequence:
        bsr.w   run_record_value_sequence-$166
.continue:
        bsr.w   run_record_value_sequence-$1b74
        tst.w   value_sequence_flag.l
        bne.b   run_record_value_sequence_resume
        tst.b   selected_value_mode.l
        bne.b   .second_display
        bsr.w   run_record_value_sequence+$63c
        bra.b   .display_ready
.second_display:
        bsr.w   run_record_value_sequence+$65a
.display_ready:
        bsr.w   run_record_value_sequence-$1b74
        bra.w   run_record_value_sequence+$32c

        ; Alternate entry +$88: publish and enter the saved continuation.
run_record_value_sequence_resume:
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

run_record_value_sequence_end:
        ifne    run_record_value_sequence_end-run_record_value_sequence-$92
        fail    "record value sequence size changed"
        endif
