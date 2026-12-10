; Register three resources for the selected-record status path.
; Every mapped caller belongs to the verified selected-record context.
; The resource pointer is also used by the matched game-choice setup.
; Resource and helper bounds and runtime behavior remain unproven.

        org     $00ff7208

record_resource_pointer       equ     $00ffc6cc
register_choice_descriptor    equ     $00ff4152

prepare_record_resource_choices_com42_7208:
        ; Register resource offsets $60, $80 and $20 in slots zero to two.
        movea.l record_resource_pointer.l,a2
        adda.l  #$60,a2
        clr.b   d0
        bsr.w   register_choice_descriptor
        movea.l record_resource_pointer.l,a2
        adda.l  #$80,a2
        move.b  #$1,d0
        bsr.w   register_choice_descriptor
        movea.l record_resource_pointer.l,a2
        adda.l  #$20,a2
        move.b  #$2,d0
        bra.w   register_choice_descriptor

prepare_record_resource_choices_com42_7208_end:
        ifne    prepare_record_resource_choices_com42_7208_end-$00ff7242
        fail    "prepare_record_resource_choices_com42_7208 size changed"
        endif
