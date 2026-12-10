; Publish the odd mode for a record selection.
; COM_10.P [0x7652,0x7664); 18 bytes in 30 game images.
; Combine twice the selected option with the task mode, add one, and
; branch to the existing mode publisher. A matched selection task calls
; this routine.

        org     $00ff7652

selected_option                equ     $00ffced4
publish_selection_mode         equ     $00ff2f94

publish_record_selection_odd_mode:
        ; Calculate the odd mode for the selected option.
        move.w    selected_option.l,d0
        lsl.w     #$1,d0
        add.w     $28(a0),d0
        addq.w    #$1,d0
        bra.w     publish_selection_mode

publish_record_selection_odd_mode_end:
        ifne    publish_record_selection_odd_mode_end-publish_record_selection_odd_mode-$12
        fail    "publish_record_selection_odd_mode size changed"
        endif
