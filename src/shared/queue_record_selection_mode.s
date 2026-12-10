; Publish the record selection mode.
; COM_10.P [0x7680,0x7696); 22 bytes in 30 game images.
; Select mode $2E for four choices or $5E otherwise, then branch to
; the existing display-mode publisher. Task state remains caller-owned.

        org     $00ff7680

publish_selection_mode         equ     $00ff2f94

queue_record_selection_mode:
        ; Choose the display mode from the task choice count.
        move.w    #$2e,d0
        cmpi.w    #$4,$2a(a0)
        beq.w     publish_selection_mode
        move.w    #$5e,d0
        bra.w     publish_selection_mode

queue_record_selection_mode_end:
        ifne    queue_record_selection_mode_end-queue_record_selection_mode-$16
        fail    "queue_record_selection_mode size changed"
        endif
