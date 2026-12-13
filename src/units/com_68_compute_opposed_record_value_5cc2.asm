; Apply the opposing record fields or read the indexed actor value.
; COM_68.P at +$5CC2. A0 points to the task record.
; Keep each intervening helper or table in the original image.

        org     $00ff5cc2

field_selector                         equ     $0021aae4
choice_value                           equ     $0021ab02
choice_type                            equ     $0021ab04
acting_record                          equ     $0021abda
target_record                          equ     $0021abde
action_mode                            equ     $0021abec
action_value                           equ     $0021abf0
com_68_lookup_record_field_pair_a74c   equ     $00ffa74c
select_secondary_actor_attribute       equ     $00ffa7f6

        ; Only modes 1 through 4 select a calculation. Other values return unchanged.
com_68_compute_opposed_record_value_5cc2:
        cmpi.w   #$1,action_mode.l
        beq.w    modes_one_and_two
        cmpi.w   #$2,action_mode.l
        beq.w    modes_one_and_two
        cmpi.w   #$3,action_mode.l
        beq.w    mode_three
        cmpi.w   #$4,action_mode.l
        beq.w    mode_four
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    19642

        ; Choice type seven uses half of the second lookup result.
modes_one_and_two:
        movea.l  target_record.l,a1
        bsr.w    com_68_lookup_record_field_pair_a74c
        cmpi.b   #$7,choice_type.l
        bne.b    subtract_target_term
        move.w   d2,d1
        lsr.w    #$1,d1

subtract_target_term:
        clr.w    d0
        move.b   choice_value.l,d0
        sub.w    d1,d0
        bmi.b    minimum_choice
        cmpi.w   #$2,d0
        bcc.b    save_choice

minimum_choice:
        move.w   #$2,d0

save_choice:
        move.w   d0,action_value.l
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    314

        ; Add the actor attribute before subtracting the second target field.
mode_three:
        movea.l  acting_record.l,a1
        clr.w    d0
        move.b   $4a(a1),d0
        bsr.w    select_secondary_actor_attribute
        add.w    d1,d0
        movea.l  target_record.l,a1
        bsr.w    com_68_lookup_record_field_pair_a74c
        sub.w    d2,d0
        bmi.b    minimum_opposed
        cmpi.w   #$2,d0
        bcc.b    save_opposed

minimum_opposed:
        move.w   #$2,d0

save_opposed:
        move.w   d0,action_value.l
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    352

        ; Read a byte relative to actor offset $67. This path has no minimum clamp.
mode_four:
        movea.l  acting_record.l,a1
        move.w   field_selector.l,d0
        addi.w   #$67,d0
        clr.w    d1
        move.b   (a1,d0.w),d1
        move.w   d1,action_value.l
        rts
