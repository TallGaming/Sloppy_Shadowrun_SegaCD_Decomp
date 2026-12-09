; Derive an action result field from two values.
; COM_42.P [0x9FF6,0xA056); 96 bytes in 3 overlays.
; Clear result fields $FFC4E0/$FFC4E2. Adjust the word at $FFC72A
; by half the difference between $FFC4D4 and $FFC4D8. Return with
; zero when the subtraction is negative; cap the addition at three.
; Use the result to index the overlay table and publish its byte at
; $FFC4E0. The action dispatcher calls this path. Bounds are unproven.

        org     $00ff9ff6

action_result_field            equ     $00ffc4e0
second_action_result_field     equ     $00ffc4e2
first_action_value             equ     $00ffc4d4
second_action_value            equ     $00ffc4d8
base_action_level              equ     $00ffc72a
action_level_table             equ     $00ff9774

derive_alternate_action_level_com42:
        ; Clear the result fields and compare the action values.
        clr.w     action_result_field.l
        clr.w     second_action_result_field.l
        move.w    first_action_value.l,d0
        cmp.w     second_action_value.l,d0
        bcc.b     derive_alternate_action_level_com42_increase_level
        move.w    second_action_value.l,d1
        sub.w     first_action_value.l,d1
        lsr.w     #$1,d1
        move.w    base_action_level.l,d0
        sub.w     d1,d0
        bpl.b     derive_alternate_action_level_com42_publish_level
        rts
derive_alternate_action_level_com42_increase_level:
        ; Increase the level and cap the result at three.
        sub.w     second_action_value.l,d0
        lsr.w     #$1,d0
        add.w     base_action_level.l,d0
        cmpi.w    #$4,d0
        bcs.b     derive_alternate_action_level_com42_publish_level
        move.w    #$3,d0
derive_alternate_action_level_com42_publish_level:
        ; Read the overlay table and publish the selected value.
        clr.w     d1
        lea.l     action_level_table.l,a2
        move.b    (a2,d0.w),d1
        move.w    d1,action_result_field.l
        rts

derive_alternate_action_level_com42_end:
        ifne    derive_alternate_action_level_com42_end-derive_alternate_action_level_com42-$60
        fail    "derive_alternate_action_level_com42 size changed"
        endif
