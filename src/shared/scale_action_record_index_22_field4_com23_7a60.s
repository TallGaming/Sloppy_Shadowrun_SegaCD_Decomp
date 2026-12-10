; Shadowrun Sega CD -- scale action record index 22 field4 com23 7a60.
;
; Reference COM_23.P [0x7A60,0x7A6C), 12 bytes;
; 8 exact game occurrences have mapped direct callers.
; The matched record-action or option path establishes game-code provenance.

        org     $00ff7a60

action_record_processor       equ     $00ff7a8a

scale_action_record_index_22_field4_com23_7a60:
        ; Scale the record index and select the action field.
        mulu.w  #$16,d0
        move.w  #$4,d1
        bra.w   action_record_processor

scale_action_record_index_22_field4_com23_7a60_end:
        ifne    scale_action_record_index_22_field4_com23_7a60_end-$00ff7a6c
        fail    "scale_action_record_index_22_field4_com23_7a60 size changed"
        endif
