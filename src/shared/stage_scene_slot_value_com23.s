; COM_23.P +$163A | 2 mapped copies.
; Select mode 3 for scene slot zero or mode 4 for the second slot.
; Publish the step and phase before setting the slot request bit.

        org     $00ff163a

scene_flags              equ     $00ffb853
first_mode               equ     $00ffb88c
second_mode              equ     $00ffb88e
first_step               equ     $00ffb890
second_step              equ     $00ffb892
first_value              equ     $00ffb894
second_value             equ     $00ffb896

stage_scene_slot_value:
        tst.w   $2c(a0)
        beq.b   first_slot
        clr.w   d0
        move.b  $38(a0),d0
        move.w  d0,second_step.l
        move.w  #$4,second_mode.l
        move.w  $3a(a0),second_value.l
        bset.b  #$7,scene_flags.l
        rts

first_slot:
        clr.w   d0
        move.b  $38(a0),d0
        move.w  d0,first_step.l
        move.w  #$3,first_mode.l
        move.w  $3a(a0),first_value.l
        bset.b  #$0,scene_flags.l
        rts
