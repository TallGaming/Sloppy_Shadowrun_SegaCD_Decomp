; Derive an action-display value for COM_42.
; COM_42.P [0xA0A2,0xA0D0); 46 bytes in 3 game images.
; Combine the current action inputs, check the result, and publish a
; table-derived byte in the action display field. Matched action-result
; routines use the same state. Table bounds remain unproven.

        org     $00ffa0a2

action_input                   equ     $00ffc4d8
action_display_value           equ     $00ffc4e4
action_base_value              equ     $00ffc72e
action_value_table             equ     $00ff9774

derive_action_display_value_com42:
        ; Calculate the action display input.
        clr.w     action_display_value.l
        move.w    action_input.l,d0
        lsr.w     #$1,d0
        move.w    action_base_value.l,d1
        sub.w     d0,d1
        bpl.b     derive_action_display_value_com42_lookup_action_value
        rts
derive_action_display_value_com42_lookup_action_value:
        ; Look up and publish the action value.
        clr.w     d0
        lea.l     action_value_table.l,a2
        move.b    (a2,d1.w),d0
        move.w    d0,action_display_value.l
        rts

derive_action_display_value_com42_end:
        ifne    derive_action_display_value_com42_end-derive_action_display_value_com42-$2e
        fail    "derive_action_display_value_com42 size changed"
        endif
