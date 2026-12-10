; Copy the record-choice fields.
; COM_10.P [0x7B9A,0x7BAC); 18 bytes in 32 game images.
; Copy ten words from A1 to the choice-state block at $21AB00.
; Record-option detail routines use this block. Bounds are unproven.

        org     $00ff7b9a

record_choice_state            equ     $0021ab00

copy_record_choice_fields:
        ; Set up the record-choice state copy.
        lea.l     record_choice_state.l,a2
        move.w    #$9,d0
copy_record_choice_fields_copy_word:
        ; Copy one choice-state word.
        move.w    (a1)+,(a2)+
        dbra      d0,copy_record_choice_fields_copy_word
        rts

copy_record_choice_fields_end:
        ifne    copy_record_choice_fields_end-copy_record_choice_fields-$12
        fail    "copy_record_choice_fields size changed"
        endif
