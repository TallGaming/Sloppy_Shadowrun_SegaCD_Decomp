; Register three selected-record choice resource slots.
; COM_23.P [0x6DAA,0x6DE4), 58 bytes in two overlays. The matched
; adjacent choice routine uses the same registration helper. For slots
; zero, one and two, pass offsets $60, $80 and $20 from the record pointer
; at $FFC5CC. The descriptor data, helper and bounds remain separate.

        org     $00ff6daa

choice_record_pointer  equ     $00ffc5cc
register_choice_slot   equ     $00ff3bb0

prepare_record_choice_resource_slots_com23:
        movea.l choice_record_pointer.l,a2
        adda.l  #$60,a2
        clr.b   d0
        bsr.w   register_choice_slot
        movea.l choice_record_pointer.l,a2
        adda.l  #$80,a2
        move.b  #1,d0
        bsr.w   register_choice_slot
        movea.l choice_record_pointer.l,a2
        adda.l  #$20,a2
        move.b  #2,d0
        bra.w   register_choice_slot

prepare_record_choice_resource_slots_com23_end:
        ifne    prepare_record_choice_resource_slots_com23_end-prepare_record_choice_resource_slots_com23-$3a
        fail    "record choice resource slot size changed"
        endif
