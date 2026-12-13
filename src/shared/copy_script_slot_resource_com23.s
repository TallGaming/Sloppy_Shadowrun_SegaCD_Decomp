; Use the packed offset and slot to load the scene resource.
; COM_23.P +$1E7C. Opcode $0B uses the pointer at +$1884.

        org     $00ff1e7c

slot_resources             equ     $00ffc5cc
load_slot                  equ     $00ff3bb0

copy_script_slot_resource_com23:
        move.b    d0,d1
        lsr.w     #$3,d0
        andi.l    #$1fff,d0
        movea.l   slot_resources.l,a2
        adda.l    d0,a2
        move.b    d1,d0
        bra.w     load_slot
