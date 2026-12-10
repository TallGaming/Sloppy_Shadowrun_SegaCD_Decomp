; Shadowrun Sega CD -- copy action values to the action-result buffer.
;
; Reference COM_23.P [0x5EAE,0x5ED2), 36 bytes; 2 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing copy_selected_record_values path.
; Relative helper targets are verified at each mapped occurrence.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5eae

action_result_buffer                    equ     $00ffc356
action_value_list              equ     $00ffc71c

copy_action_result_values_com_23_5eae:
        lea     action_result_buffer.l,a2
        lea     action_value_list.l,a3
        andi.w  #$001f,d1
        beq.b   .terminate
        subq.w  #1,d1
.copy_value:
        move.b  (a3)+,d0
        addq.b  #1,d0
        move.b  d0,(a2)+
        dbra    d1,.copy_value
.terminate:
        move.b  #$ff,(a2)
        rts

copy_action_result_values_com_23_5eae_end:
        ifne    copy_action_result_values_com_23_5eae_end-copy_action_result_values_com_23_5eae-$24
        fail    "selected record value copy size changed"
        endif
