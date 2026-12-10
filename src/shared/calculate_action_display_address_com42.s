; Calculate the action-display tile address.
; COM_42.P [0x7000,0x701C); 28 bytes in 6 game images.
; Combine the two action-display state words and add tile base $9800.
; Matched action-result display routines call this helper.

        org     $00ff7000

display_state_a                equ     $00ffc542
display_state_b                equ     $00ffc544

calculate_action_display_address_com42:
        ; Calculate the action-display tile address.
        move.w    display_state_b.l,d0
        lsl.w     #$6,d0
        add.w     display_state_a.l,d0
        add.w     display_state_a.l,d0
        lsl.w     #$5,d0
        addi.w    #$9800,d0
        rts

calculate_action_display_address_com42_end:
        ifne    calculate_action_display_address_com42_end-calculate_action_display_address_com42-$1c
        fail    "calculate_action_display_address_com42 size changed"
        endif
