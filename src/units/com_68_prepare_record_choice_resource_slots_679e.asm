; Load three record choice resources into slots zero through two.
; COM_68.P +$679E

        org     $00ff679e

record_resources           equ     $00ffce8e
set_resource_slot          equ     $00ff36a6

com_68_prepare_record_choice_resource_slots_679e:
        movea.l   record_resources.l,a2
        adda.l    #$60,a2
        clr.b     d0
        bsr.w     set_resource_slot
        movea.l   record_resources.l,a2
        adda.l    #$80,a2
        move.b    #$1,d0
        bsr.w     set_resource_slot
        movea.l   record_resources.l,a2
        adda.l    #$20,a2
        move.b    #$2,d0
        bra.w     set_resource_slot
