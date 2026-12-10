; Register three selected-record choice descriptors.
; Every mapped caller follows the same path to matched record details.
; The helper reads descriptor data; the first and second descriptors match
; maintained choice data. All three match across the eight game overlays.
; Descriptor and helper bounds and runtime behavior remain unproven.

        org     $00ff71de

first_choice_descriptor       equ     $00ff7f1c
second_choice_descriptor      equ     $00ff7f5c
third_choice_descriptor       equ     $00ff7f3c
register_choice_descriptor    equ     $00ff4152

prepare_three_record_choice_resources_com42_71de:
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

prepare_three_record_choice_resources_com42_71de_end:
        ifne    prepare_three_record_choice_resources_com42_71de_end-$00ff7208
        fail    "prepare_three_record_choice_resources_com42_71de size changed"
        endif
