; Prepare resource pointers for the record-choice task.
; COM_10.P [0x7664,0x7680); 28 bytes in 30 game images.
; Register the two existing choice descriptors in slots zero and two.
; The mapped selection caller also initializes the matched three-choice
; task and publishes its selection mode.

        org     $00ff7664

first_choice_descriptor        equ     $00ff7716
second_choice_descriptor       equ     $00ff7736
register_choice_descriptor     equ     $00ff3474

prepare_record_choice_resources:
        ; Register the two record-choice resources.
        lea.l     first_choice_descriptor.l,a2
        move.b    #$0,d0
        bsr.w     register_choice_descriptor
        lea.l     second_choice_descriptor.l,a2
        move.b    #$2,d0
        bra.w     register_choice_descriptor

prepare_record_choice_resources_end:
        ifne    prepare_record_choice_resources_end-prepare_record_choice_resources-$1c
        fail    "prepare_record_choice_resources size changed"
        endif
