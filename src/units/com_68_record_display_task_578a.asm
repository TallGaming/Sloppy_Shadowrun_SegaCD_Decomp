; Shadowrun Sega CD -- COM_68.P record-display task at +0x578A
;
; Canonical [0x578A,0x5838), 174 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4C0E, +0x5BB0, +0x5C8A, +0x5D5E enter this routine. Its layout
; and game-record state match the maintained source in the related overlay.
; Referenced helper and table bodies remain outside this unit. Record,
; list and display bounds and runtime remain unproven.

        org     $00ff578a

display_work_buffer            equ     $00203c00
record_result_buffer           equ     $0021a800
record_display_value           equ     $0021abfa
record_display_callback        equ     $00ff5842
record_display_state           equ     $00ffce3a
display_pointer_table          equ     $00ffce86
display_helper_3c38            equ     $00ff3e1c
display_helper_4020            equ     $00ff41fa
display_helper_61c6            equ     $00ff6476
display_helper_2f94            equ     $00ff31e8
display_helper_64ea            equ     $00ff6790
display_helper_325c            equ     $00ff348e

com_68_record_display_task_578a:
        ; Prepare the record-display task.
        lea.l     record_display_callback.l,a1
        bsr.w     display_helper_3c38
        bcc.b     com_68_record_display_task_578a_continue_task_setup
        rts
com_68_record_display_task_578a_continue_task_setup:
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
com_68_record_display_task_578a_process_result_entries:
        ; Process the result entries.
        move.b    (a3)+,d0
        lsl.b     #$2,d0
        move.b    d0,(a2)+
        bsr.w     display_helper_325c
        andi.b    #$7,d0
        addq.w    #$1,d0
        move.b    d0,(a2)+
        dbra      d4,com_68_record_display_task_578a_process_result_entries
        move.w    #$201,$22(a1)
        lea.l     record_result_buffer.l,a2
        move.w    #$f,d0
com_68_record_display_task_578a_clear_result_words:
        ; Clear the result words.
        clr.w     (a2)+
        dbra      d0,com_68_record_display_task_578a_clear_result_words
        rts

com_68_record_display_task_578a_end:
        ifne    com_68_record_display_task_578a_end-$00ff5838
        fail    "COM_50.P record-display task size changed"
        endif
