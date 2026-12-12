; COM_10.P +$7F0C | 31 mapped copies.
; The scene transition stores the slot at +$2C and the phase at +$3A.
; Slot zero uses mode 3. The other slot uses mode 4.

        org     $00ff7f0c

scene_flags              equ     $00ffc353
first_mode               equ     $00ffc38c
second_mode              equ     $00ffc38e
first_step               equ     $00ffc390
second_step              equ     $00ffc392
first_value              equ     $00ffc394
second_value             equ     $00ffc396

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
