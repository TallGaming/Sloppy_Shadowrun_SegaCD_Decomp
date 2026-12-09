; Derive a second action result field.
; COM_53.P [0xA000,0xA04E); 78 bytes in 3 overlays.
; Clear the two result fields. Subtract $FFC4D6 from $FFC4D4, halve
; the word, add $FFC738 and cap it at three. Subtract half of $FFC4D8;
; return with the fields clear if negative. Otherwise use the result
; to index the overlay table and publish its byte at $FFC4E2. The action
; dispatcher calls this path. Arithmetic and table bounds are unproven.

        org     $00ffa000

first_result_field             equ     $00ffc4e0
second_result_field            equ     $00ffc4e2
first_action_value             equ     $00ffc4d4
second_action_value            equ     $00ffc4d6
third_action_value             equ     $00ffc4d8
base_action_level              equ     $00ffc738
action_level_table             equ     $00ff98e4

derive_second_action_result_com53:
        ; Clear both fields and calculate the capped table index.
        clr.w     first_result_field.l
        clr.w     second_result_field.l
        move.w    first_action_value.l,d2
        sub.w     second_action_value.l,d2
        move.w    d2,d0
        lsr.w     #$1,d2
        add.w     base_action_level.l,d2
        cmpi.w    #$4,d2
        bcs.b     derive_second_action_result_com53_subtract_third_value
        move.w    #$3,d2
derive_second_action_result_com53_subtract_third_value:
        ; Subtract half of the third action value.
        move.w    third_action_value.l,d1
        lsr.w     #$1,d1
        sub.w     d1,d2
        bpl.b     derive_second_action_result_com53_publish_result
        rts
derive_second_action_result_com53_publish_result:
        ; Publish the indexed table byte.
        clr.w     d1
        lea.l     action_level_table.l,a2
        move.b    (a2,d2.w),d1
        move.w    d1,second_result_field.l
        rts

derive_second_action_result_com53_end:
        ifne    derive_second_action_result_com53_end-derive_second_action_result_com53-$4e
        fail    "derive_second_action_result_com53 size changed"
        endif
