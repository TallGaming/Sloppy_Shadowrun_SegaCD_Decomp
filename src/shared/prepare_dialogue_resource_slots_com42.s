; Select a single dialogue descriptor or a pair of resources for mode one.
; COM_42.P +$17C8

        org     $00ff17c8

dialogue_mode              equ     $00ffba48
dialogue_descriptor        equ     $00ff1802
set_resource_slot          equ     $00ff4152
record_resources           equ     $00ffc6cc

prepare_dialogue_resource_slots_com42:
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
