; Dialogue mode one uses two resource slots. Other modes use slot three.
; COM_10.P +$1522

        org     $00ff1522

dialogue_mode              equ     $00ffc448
dialogue_descriptor        equ     $00ff155c
set_resource_slot          equ     $00ff3474
record_resources           equ     $00ffce8e

prepare_dialogue_resource_slots_com10:
        cmpi.w    #$1,dialogue_mode.l
        beq.b     load_resource_pair
        lea.l     dialogue_descriptor.l,a2
        move.b    #$3,d0
        bra.w     set_resource_slot

load_resource_pair:
        lea.l     dialogue_descriptor.l,a2
        move.b    #$2,d0
        bsr.w     set_resource_slot
        movea.l   record_resources.l,a2
        adda.l    #$20,a2
        move.b    #$3,d0
        bra.w     set_resource_slot
