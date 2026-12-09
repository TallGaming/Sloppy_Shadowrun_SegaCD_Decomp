; Shadowrun Sega CD -- run the selected-record display sequence
;
; COM_10.P [0x5954,0x59BE); 106 bytes in 31 COM overlays.
; Input: A0 points to the task record and A1 to a selected record. The BSR
; return PC is consumed into A0+$38, and A1 is saved at A0+$3C. Helpers
; may yield; a nonzero task byte A0+$2C causes an early RTS. $FFBD30 selects
; the alternate display path. $21ABDE supplies the selected record pointer;
; $21ABF2 is copied to $21ABF8. Tail branches enter the separate resume
; target at entry-$6E or the dispatcher at entry+$236.
; D0, A1 and condition codes may change; other helper effects are unknown.
; No VDP register is accessed directly. Relative calls: entry+$6A, +$9C,
; +$4BC, -$1C6A, -$4D0, -$25C and +$582. The display helper at +$4BC
; remains separate; its COM_50.P implementation is a different variant.
;
        org     $00ff5954

display_sequence_flag   equ     $00ffbd30
selected_record_pointer equ     $0021abde
display_source_word     equ     $0021abf2
display_saved_word      equ     $0021abf8

run_record_display_sequence:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.l  a1,$3c(a0)
        bsr.w   run_record_display_sequence+$6a
        bsr.w   run_record_display_sequence+$9c
        tst.w   display_sequence_flag.l
        bne.b   .alternate
        bsr.w   run_record_display_sequence+$4bc
        bsr.w   run_record_display_sequence-$1c6a
        movea.l selected_record_pointer.l,a1
        cmpi.b  #3,$47(a1)
        bne.b   .alternate
        bsr.w   run_record_display_sequence-$4d0
        bsr.w   run_record_display_sequence-$1c6a
        tst.b   $2c(a0)
        beq.b   .save_display_word
        rts
.alternate:
        bsr.w   run_record_display_sequence-$25c
.save_display_word:
        move.w  display_source_word.l,display_saved_word.l
        bsr.w   run_record_display_sequence-$1c6a
        tst.w   display_sequence_flag.l
        bne.w   run_record_display_sequence-$6e
        bsr.w   run_record_display_sequence+$582
        bsr.w   run_record_display_sequence-$1c6a
        bra.w   run_record_display_sequence+$236

run_record_display_sequence_end:
        ifne    run_record_display_sequence_end-run_record_display_sequence-$6a
        fail    "record display sequence size changed"
        endif
