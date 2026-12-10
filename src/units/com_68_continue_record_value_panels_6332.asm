; Shadowrun Sega CD -- continue the selected-record value panel path.
;
; COM_68.P [0x6332,0x6350), 30 bytes; mapped direct callers
; +0x4868, +0x4B2E, +0x4D2C also call a matched record-value panel routine in their
; mapped parent functions. The final jump targets mapped code at +0x5EA2.
; Helper effects and runtime behavior remain unproven.

        org     $00ff6332

queue_display_update           equ     $00ff31e8
prepare_panel_continuation     equ     $00ff6350
wait_for_panel_continuation    equ     $00ff3f1e
record_panel_continuation      equ     $00ff5ea2

com_68_continue_record_value_panels_6332:
        ; Save the caller continuation before the panel steps.
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.w  #$29,d0
        bsr.w   queue_display_update
        bsr.w   prepare_panel_continuation
        bsr.w   wait_for_panel_continuation
        jmp     record_panel_continuation.l

com_68_continue_record_value_panels_6332_end:
        ifne    com_68_continue_record_value_panels_6332_end-$00ff6350
        fail    "com_68_continue_record_value_panels_6332 size changed"
        endif
