; Register three selected-record choice descriptors.
; Every mapped caller follows the same path to matched record details.
; The helper reads descriptor data; the first and second descriptors match
; maintained choice data. All three match across the eight game overlays.
; Descriptor and helper bounds and runtime behavior remain unproven.

        org     $00ff6d80

first_choice_descriptor       equ     $00ff7b06
second_choice_descriptor      equ     $00ff7b46
third_choice_descriptor       equ     $00ff7b26
register_choice_descriptor    equ     $00ff3bb0

prepare_three_record_choice_resources_com23_6d80:
        ; Register the descriptors in slots zero, two and three.
        lea.l   first_choice_descriptor.l,a2
        move.b  #$0,d0
        bsr.w   register_choice_descriptor
        lea.l   second_choice_descriptor.l,a2
        move.b  #$2,d0
        bsr.w   register_choice_descriptor
        lea.l   third_choice_descriptor.l,a2
        move.b  #$3,d0
        bra.w   register_choice_descriptor

prepare_three_record_choice_resources_com23_6d80_end:
        ifne    prepare_three_record_choice_resources_com23_6d80_end-$00ff6daa
        fail    "prepare_three_record_choice_resources_com23_6d80 size changed"
        endif
