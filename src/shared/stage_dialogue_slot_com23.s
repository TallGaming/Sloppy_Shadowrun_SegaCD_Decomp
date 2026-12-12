; COM_23.P +$1474 | 2 mapped copies.
; The dialogue task has already masked the slot number to one bit.
; Publish its requested ID and chosen slot before setting request bit 2.
; The task waits one tick before it starts or updates the transition.

        org     $00ff1474

scene_flags              equ     $00ffb853
pending_id               equ     $00ffb8a0
pending_slot             equ     $00ffb8ce
requested_id             equ     $00ffc70c
chosen_slot              equ     $00ffc70e

stage_dialogue_slot:
        move.w  requested_id.l,d0
        move.w  d0,pending_id.l
        move.w  chosen_slot.l,d0
        move.w  d0,pending_slot.l
        bset.b  #$2,scene_flags.l
        rts
