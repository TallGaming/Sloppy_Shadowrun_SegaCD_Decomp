; Advance a selected-record panel and resume its existing task continuation.
; The task continuation is taken from the stack, as in the matched panel path.
; External panel and task helpers remain separate.

        org     $00ff5a94

selection_flag          equ $0021ac17
selection_mode          equ $0021ac00
publish_panel_mode      equ $00ff2f94
prepare_panel           equ $00ff5adc
wait_record_task        equ $00ff3cea
prepare_flagged_panel   equ $00ff6060
prepare_default_panel   equ $00ff5f36
prepare_alternate_panel equ $00ff5f52
resume_panel_task       equ $00ff5b48

advance_record_selection_panel:
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.w  #$29,d0
        bsr.w   publish_panel_mode
        move.w  #$2a,d0
        bsr.w   publish_panel_mode
        bsr.w   prepare_panel
        bsr.w   wait_record_task
        tst.b   selection_flag.l
        beq.b   advance_record_selection_panel_check_mode
        bsr.w   prepare_flagged_panel
        bra.b   advance_record_selection_panel_resume

advance_record_selection_panel_check_mode:
        tst.w   selection_mode.l
        bne.b   advance_record_selection_panel_alternate
        bsr.w   prepare_default_panel
        bra.b   advance_record_selection_panel_resume

advance_record_selection_panel_alternate:
        bsr.w   prepare_alternate_panel

advance_record_selection_panel_resume:
        bsr.w   wait_record_task
        bra.w   resume_panel_task
