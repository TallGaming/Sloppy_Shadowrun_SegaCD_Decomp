; Use both resource slots for dialogue mode one. Otherwise load only slot three.
; SRUN_A.P +$0DE0.

        org     $00ff0de0

scene_mode                 equ     $00ffc448
wait_callback              equ     $00ff0e1a
load_slot                  equ     $00ff47bc
slot_resources             equ     $00ffce8e

srun_a_prepare_dialogue_resource_slots_0de0:
        cmpi.w    #$1,scene_mode.l
        beq.b     load_resource_pair
        lea.l     wait_callback.l,a2
        move.b    #$3,d0
        bra.w     load_slot

load_resource_pair:
        lea.l     wait_callback.l,a2
        move.b    #$2,d0
        bsr.w     load_slot
        movea.l   slot_resources.l,a2
        adda.l    #$20,a2
        move.b    #$3,d0
        bra.w     load_slot
