; Shadowrun Sega CD -- COM_50.P record-display task at +0x54D4
;
; Canonical [0x54D4,0x5582), 174 bytes; main-CPU base $FF0000.
; Mapped callers at +0x494E, +0x58FC, +0x59D6, +0x5AAA enter this unit; at least one caller
; is in matched game code.
; Prepare record-display task fields and result-buffer entries. Matched
; record-display sequences call this path. The callback and helper
; bodies remain outside this unit. Bounds and runtime remain unproven.

        org     $00ff54d4

display_work_buffer            equ     $00203c00
record_result_buffer           equ     $0021a800
record_display_value           equ     $0021abfa
record_display_callback        equ     $00ff558c
record_display_state           equ     $00ffce3a
display_pointer_table          equ     $00ffce86
display_helper_3c38            equ     $00ff3c38
display_helper_4020            equ     $00ff4020
display_helper_61c6            equ     $00ff61c6
display_helper_2f94            equ     $00ff2f94
display_helper_64ea            equ     $00ff64ea
display_helper_325c            equ     $00ff325c

com_50_record_display_task_54d4:
        ; Prepare the record-display task.
        lea.l     record_display_callback.l,a1
        bsr.w     display_helper_3c38
        bcc.b     com_50_record_display_task_54d4_continue_task_setup
        rts
com_50_record_display_task_54d4_continue_task_setup:
        move.b    #$ff,$2c(a0)
        move.l    a0,$30(a1)
        movem.l   a1,-(a7)
        lea.l     display_work_buffer.l,a1
        move.w    #$5900,d0
        move.w    #$400,d1
        bsr.w     display_helper_4020
        addi.w    #$800,d0
        bsr.w     display_helper_4020
        move.w    #$2,d5
        bsr.w     display_helper_61c6
        move.w    #$9c,d0
        movea.l   display_pointer_table.l,a2
        movea.l   (a2,d0.w),a3
        move.w    d5,$4(a3)
        move.w    #$a0,d1
        movea.l   (a2,d1.w),a3
        move.w    d5,$4(a3)
        lsr.w     #$2,d0
        bsr.w     display_helper_2f94
        bsr.w     display_helper_64ea
        movem.l   (a7)+,a1
        movea.l   a1,a2
        adda.l    #$48,a2
        lea.l     record_display_state.l,a3
        move.w    record_display_value.l,d4
        subq.w    #$1,d4
com_50_record_display_task_54d4_process_result_entries:
        ; Process the result entries.
        move.b    (a3)+,d0
        lsl.b     #$2,d0
        move.b    d0,(a2)+
        bsr.w     display_helper_325c
        andi.b    #$7,d0
        addq.w    #$1,d0
        move.b    d0,(a2)+
        dbra      d4,com_50_record_display_task_54d4_process_result_entries
        move.w    #$201,$22(a1)
        lea.l     record_result_buffer.l,a2
        move.w    #$f,d0
com_50_record_display_task_54d4_clear_result_words:
        ; Clear the result words.
        clr.w     (a2)+
        dbra      d0,com_50_record_display_task_54d4_clear_result_words
        rts

com_50_record_display_task_54d4_end:
        ifne    com_50_record_display_task_54d4_end-$00ff5582
        fail    "COM_50.P record-display task size changed"
        endif
