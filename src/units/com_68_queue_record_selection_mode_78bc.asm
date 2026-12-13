; Select mode $2E for choice four and $5E for the other choices.
; COM_68.P +$78BC

        org     $00ff78bc

publish_selection_mode     equ     $00ff31e8

com_68_queue_record_selection_mode_78bc:
        move.w    #$2e,d0
        cmpi.w    #$4,$2a(a0)
        beq.w     publish_selection_mode
        move.w    #$5e,d0
        bra.w     publish_selection_mode
