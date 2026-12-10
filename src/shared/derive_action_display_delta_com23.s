; Derive action-display delta values for COM_23.
; COM_23.P [0x920C,0x925E); 82 bytes in 2 game images.
; Clear the shared action-display fields, calculate a delta from the
; action inputs, and publish a value through the existing table. Matched
; COM_23 action displays use the same fields. Bounds remain unproven.

        org     $00ff920c

first_action_display_value     equ     $00ffc3e0
second_action_display_value    equ     $00ffc3e2
action_input_a                 equ     $00ffc3d4
action_input_b                 equ     $00ffc3d6
action_input_c                 equ     $00ffc3d8
action_base_value              equ     $00ffc638
action_value_table             equ     $00ff8ae4

derive_action_display_delta_com23:
        ; Clear the action display fields.
        clr.w     first_action_display_value.l
        clr.w     second_action_display_value.l
        move.w    action_input_a.l,d2
        sub.w     action_input_b.l,d2
        move.w    d2,d0
        bne.b     derive_action_display_delta_com23_calculate_delta
        rts
derive_action_display_delta_com23_calculate_delta:
        ; Calculate the action input delta.
        lsr.w     #$1,d2
        add.w     action_base_value.l,d2
        cmpi.w    #$4,d2
        bcs.b     derive_action_display_delta_com23_apply_delta
        move.w    #$3,d2
derive_action_display_delta_com23_apply_delta:
        move.w    action_input_c.l,d1
        lsr.w     #$1,d1
        sub.w     d1,d2
        bpl.b     derive_action_display_delta_com23_publish_action_value
        rts
derive_action_display_delta_com23_publish_action_value:
        ; Publish the table-derived value.
        clr.w     d1
        lea.l     action_value_table.l,a2
        move.b    (a2,d2.w),d1
        move.w    d1,second_action_display_value.l
        rts

derive_action_display_delta_com23_end:
        ifne    derive_action_display_delta_com23_end-derive_action_display_delta_com23-$52
        fail    "derive_action_display_delta_com23 size changed"
        endif
