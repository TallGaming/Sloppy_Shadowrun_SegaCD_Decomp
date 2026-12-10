; Shadowrun Sega CD -- continue the selected-record value panel path.
;
; COM_50.P [0x6082,0x60A0), 30 bytes; mapped direct callers
; +0x4562, +0x484A, +0x4A68 also call a matched record-value panel routine in their
; mapped parent functions. The final jump targets mapped code at +0x5BDA.
; Helper effects and runtime behavior remain unproven.

        org     $00ff6082

queue_display_update           equ     $00ff2f94
prepare_panel_continuation     equ     $00ff60a0
wait_for_panel_continuation    equ     $00ff3d3a
record_panel_continuation      equ     $00ff5bda

com_50_continue_record_value_panels_6082:
        ; Save the caller continuation before the panel steps.
        movem.l (a7)+,d0
        move.l  d0,$38(a0)
        move.w  #$29,d0
        bsr.w   queue_display_update
        bsr.w   prepare_panel_continuation
        bsr.w   wait_for_panel_continuation
        jmp     record_panel_continuation.l

com_50_continue_record_value_panels_6082_end:
        ifne    com_50_continue_record_value_panels_6082_end-$00ff60a0
        fail    "com_50_continue_record_value_panels_6082 size changed"
        endif
