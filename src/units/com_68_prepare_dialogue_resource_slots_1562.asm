; Dialogue mode one pairs the static descriptor with the record resource.
; COM_68.P +$1562

        org     $00ff1562

dialogue_mode              equ     $00ffc448
dialogue_descriptor        equ     $00ff159c
set_resource_slot          equ     $00ff36a6
record_resources           equ     $00ffce8e

com_68_prepare_dialogue_resource_slots_1562:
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
