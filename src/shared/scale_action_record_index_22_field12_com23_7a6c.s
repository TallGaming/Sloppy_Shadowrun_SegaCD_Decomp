; Shadowrun Sega CD -- scale action record index 22 field12 com23 7a6c.
;
; Reference COM_23.P [0x7A6C,0x7A78), 12 bytes;
; 8 exact game occurrences have mapped direct callers.
; The matched record-action or option path establishes game-code provenance.

        org     $00ff7a6c

action_record_processor       equ     $00ff7a8a

scale_action_record_index_22_field12_com23_7a6c:
        ; Scale the record index and select the action field.
        mulu.w  #$16,d0
        move.w  #$c,d1
        bra.w   action_record_processor

scale_action_record_index_22_field12_com23_7a6c_end:
        ifne    scale_action_record_index_22_field12_com23_7a6c_end-$00ff7a78
        fail    "scale_action_record_index_22_field12_com23_7a6c size changed"
        endif
