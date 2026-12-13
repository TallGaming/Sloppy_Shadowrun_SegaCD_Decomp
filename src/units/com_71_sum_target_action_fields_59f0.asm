; Store both target action components and their sum for the display sequence.
; COM_71.P at +$59F0. A0 points to the task record.
; Keep each intervening helper or table in the original image.

        org     $00ff59f0

use_first_field                        equ     $0021ab54
target_record                          equ     $0021abde
action_mode                            equ     $0021abec
component_total                        equ     $0021abfa
base_component                         equ     $0021abfc
extra_component                        equ     $0021abfe
overlay_bonus                          equ     $00ffa682
select_primary_actor_attribute         equ     $00ffa7e4
apply_record_choice_conditional_bonus  equ     $00ffad1e

        ; Only modes 1 through 4 select a calculation. Other values return unchanged.
com_71_sum_target_action_fields_59f0:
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
        ds.b    20484

        ; Add the normalized attribute to byte +$48. Keep byte +$72 separate.
modes_one_and_two:
        movea.l  target_record.l,a1
        clr.w    d0
        move.b   $48(a1),d0
        bsr.w    select_primary_actor_attribute
        add.w    d1,d0
        clr.w    d1
        move.b   $72(a1),d1
        move.w   d0,base_component.l
        move.w   d1,extra_component.l
        add.w    d1,d0
        move.w   d0,component_total.l
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    282

        ; Mode three suppresses the extra term.
mode_three:
        movea.l  target_record.l,a1
        clr.w    d0
        move.b   $48(a1),d0
        move.w   #$0,d1
        move.w   d0,base_component.l
        move.w   d1,extra_component.l
        add.w    d1,d0
        move.w   d0,component_total.l
        rts

        ; Reserve the gap. Only the declared code ranges are inserted.
        ds.b    326

        ; Select target byte +$48 or +$4D before the final adjustment.
mode_four:
        clr.w    d0
        movea.l  target_record.l,a2
        tst.b    use_first_field.l
        beq.b    use_alternate_byte
        move.b   $48(a2),d0
        bra.b    prepare_extra_term

use_alternate_byte:
        move.b   $4d(a2),d0

        ; Use the overlay byte only for record categories below five.
prepare_extra_term:
        clr.w    d1
        cmpi.b   #$5,$47(a2)
        bcc.b    adjust_terms
        move.b   overlay_bonus.l,d1

adjust_terms:
        bsr.w    apply_record_choice_conditional_bonus
        move.w   d0,base_component.l
        move.w   d1,extra_component.l
        add.w    d1,d0
        move.w   d0,component_total.l
        rts
