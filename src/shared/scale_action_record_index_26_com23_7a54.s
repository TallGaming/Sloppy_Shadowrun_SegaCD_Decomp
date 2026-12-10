; Shadowrun Sega CD -- scale action record index 26 com23 7a54.
;
; Reference COM_23.P [0x7A54,0x7A60), 12 bytes;
; 8 exact game occurrences have mapped direct callers.
; The matched record-action or option path establishes game-code provenance.

        org     $00ff7a54

action_record_processor       equ     $00ff7a8a

scale_action_record_index_26_com23_7a54:
        ; Scale the record index and select the action field.
        mulu.w  #$1a,d0
        move.w  #$0,d1
        bra.w   action_record_processor

scale_action_record_index_26_com23_7a54_end:
        ifne    scale_action_record_index_26_com23_7a54_end-$00ff7a60
        fail    "scale_action_record_index_26_com23_7a54 size changed"
        endif
