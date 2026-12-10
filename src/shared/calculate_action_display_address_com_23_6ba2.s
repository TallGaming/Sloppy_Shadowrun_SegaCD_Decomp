; Shadowrun Sega CD -- calculate an action-display tile address.
;
; Reference COM_23.P [0x6BA2,0x6BBE), 28 bytes; 2 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing calculate_action_display_address_com42 path.
; Relative helper targets are verified at each mapped occurrence.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff6ba2

display_state_a                equ     $00ffc442
display_state_b                equ     $00ffc444

calculate_action_display_address_com_23_6ba2:
        ; Calculate the action-display tile address.
        move.w    display_state_b.l,d0
        lsl.w     #$6,d0
        add.w     display_state_a.l,d0
        add.w     display_state_a.l,d0
        lsl.w     #$5,d0
        addi.w    #$9800,d0
        rts

calculate_action_display_address_com_23_6ba2_end:
        ifne    calculate_action_display_address_com_23_6ba2_end-calculate_action_display_address_com_23_6ba2-$1c
        fail    "calculate_action_display_address_com_23_6ba2 size changed"
        endif
