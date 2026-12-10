; Prepare the two selected-record choice descriptors in COM_50.P.
; Mapped caller +0x6922 continues to the matched record-field path.
; Both 32-byte descriptors equal the maintained COM_10 choice descriptors.
; Descriptor, record and helper bounds remain unproven.

        org     $00ff76b4

first_choice_descriptor        equ     $00ff7766
second_choice_descriptor       equ     $00ff7786
register_choice_descriptor     equ     $00ff3474

com_50_prepare_record_choice_resources_76b4:
        ; Register the two record-choice resources.
        lea.l     first_choice_descriptor.l,a2
        move.b    #$0,d0
        bsr.w     register_choice_descriptor
        lea.l     second_choice_descriptor.l,a2
        move.b    #$2,d0
        bra.w     register_choice_descriptor

com_50_prepare_record_choice_resources_76b4_end:
        ifne    com_50_prepare_record_choice_resources_76b4_end-com_50_prepare_record_choice_resources_76b4-$1c
        fail    "com_50_prepare_record_choice_resources_76b4 size changed"
        endif
