; Derive action-display values for COM_23.
; COM_23.P [0x9376,0x93DA); 100 bytes in 2 game images.
; Clear and calculate the two shared action-display words using the
; current action state and existing table. The matched COM_23 action
; display reads the same result fields. Input and table bounds remain
; unproven.

        org     $00ff9376

first_action_display_value     equ     $00ffc3e0
second_action_display_value    equ     $00ffc3e2
action_input_a                 equ     $00ffc3d4
action_input_b                 equ     $00ffc3d8
action_base_value              equ     $00ffc62a
action_value_table             equ     $00ff8ae4

derive_action_display_values_com23:
        ; Clear the action display fields.
        clr.w     first_action_display_value.l
        clr.w     second_action_display_value.l
        move.w    action_input_a.l,d0
        bne.b     derive_action_display_values_com23_calculate_action_values
        rts
derive_action_display_values_com23_calculate_action_values:
        ; Calculate the action display values.
        cmp.w     action_input_b.l,d0
        bcc.b     derive_action_display_values_com23_apply_action_adjustment
        move.w    action_input_b.l,d1
        sub.w     action_input_a.l,d1
        lsr.w     #$1,d1
        move.w    action_base_value.l,d0
        sub.w     d1,d0
        bpl.b     derive_action_display_values_com23_publish_action_value
        rts
derive_action_display_values_com23_apply_action_adjustment:
        sub.w     action_input_b.l,d0
        lsr.w     #$1,d0
        add.w     action_base_value.l,d0
        cmpi.w    #$4,d0
        bcs.b     derive_action_display_values_com23_publish_action_value
        move.w    #$3,d0
derive_action_display_values_com23_publish_action_value:
        ; Publish the final action value.
        clr.w     d1
        lea.l     action_value_table.l,a2
        move.b    (a2,d0.w),d1
        move.w    d1,first_action_display_value.l
        rts

derive_action_display_values_com23_end:
        ifne    derive_action_display_values_com23_end-derive_action_display_values_com23-$64
        fail    "derive_action_display_values_com23 size changed"
        endif
