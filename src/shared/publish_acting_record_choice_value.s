; Publish the acting record choice value.
; COM_42.P [0x9F70,0x9F90); 32 bytes in 6 game images.
; Index the acting record field at +$5E with the published option and
; store the zero-extended byte in the action-result word. Matched
; record-choice and action-result routines use these fields.

        org     $00ff9f70

acting_record                  equ     $00ffc4ba
selected_option                equ     $00ffc722
action_result                  equ     $00ffc4d0

publish_acting_record_choice_value:
        ; Read and publish the acting record choice.
        movea.l   acting_record.l,a1
        adda.l    #$5e,a1
        move.w    selected_option.l,d0
        clr.w     d1
        move.b    (a1,d0.w),d1
        move.w    d1,action_result.l
        rts

publish_acting_record_choice_value_end:
        ifne    publish_acting_record_choice_value_end-publish_acting_record_choice_value-$20
        fail    "publish_acting_record_choice_value size changed"
        endif
