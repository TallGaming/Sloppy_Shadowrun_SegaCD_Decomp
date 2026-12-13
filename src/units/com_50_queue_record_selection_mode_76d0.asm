; Select mode $2E for choice four and $5E for the other choices.
; COM_50.P +$76D0

        org     $00ff76d0

publish_selection_mode     equ     $00ff2f94

com_50_queue_record_selection_mode_76d0:
        move.w    #$2e,d0
        cmpi.w    #$4,$2a(a0)
        beq.w     publish_selection_mode
        move.w    #$5e,d0
        bra.w     publish_selection_mode
