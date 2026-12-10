; Publish the even mode for a record selection.
; COM_10.P [0x7642,0x7652); 16 bytes in 30 game images.
; Combine twice the selected option with the task mode and branch to
; the existing mode publisher. A matched selection task calls this routine.

        org     $00ff7642

selected_option                equ     $00ffced4
publish_selection_mode         equ     $00ff2f94

publish_record_selection_even_mode:
        ; Calculate the even mode for the selected option.
        move.w    selected_option.l,d0
        lsl.w     #$1,d0
        add.w     $28(a0),d0
        bra.w     publish_selection_mode

publish_record_selection_even_mode_end:
        ifne    publish_record_selection_even_mode_end-publish_record_selection_even_mode-$10
        fail    "publish_record_selection_even_mode size changed"
        endif
