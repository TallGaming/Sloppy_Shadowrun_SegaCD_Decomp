; Publish a mode based on the selected record choice.
; COM_10.P [0x7058,0x7066); 14 bytes in 30 game images.
; The primary entry adds the selected choice to base $53. The internal
; entry adds the selected choice to a caller-supplied D0 base. Both
; entries branch to the existing mode publisher.

        org     $00ff7058

selected_option                equ     $00ffced4
publish_selection_mode         equ     $00ff2f94

publish_record_choice_result_mode:
        ; Use the primary record-choice mode base.
        move.w    #$53,d0
publish_record_choice_result_mode_add_selected_choice:
        ; Internal entry: add the selected choice to the caller base.
        add.w     selected_option.l,d0
        bra.w     publish_selection_mode

publish_record_choice_result_mode_end:
        ifne    publish_record_choice_result_mode_end-publish_record_choice_result_mode-$e
        fail    "publish_record_choice_result_mode size changed"
        endif
