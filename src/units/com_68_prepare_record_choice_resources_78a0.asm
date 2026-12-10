; Prepare the two selected-record choice descriptors in COM_68.P.
; Mapped caller +0x6BB0 continues to the matched record-field path.
; Both 32-byte descriptors equal the maintained COM_10 choice descriptors.
; Descriptor, record and helper bounds remain unproven.

        org     $00ff78a0

first_choice_descriptor        equ     $00ff7952
second_choice_descriptor       equ     $00ff7972
register_choice_descriptor     equ     $00ff36a6

com_68_prepare_record_choice_resources_78a0:
        ; Register the two record-choice resources.
        lea.l     first_choice_descriptor.l,a2
        move.b    #$0,d0
        bsr.w     register_choice_descriptor
        lea.l     second_choice_descriptor.l,a2
        move.b    #$2,d0
        bra.w     register_choice_descriptor

com_68_prepare_record_choice_resources_78a0_end:
        ifne    com_68_prepare_record_choice_resources_78a0_end-com_68_prepare_record_choice_resources_78a0-$1c
        fail    "com_68_prepare_record_choice_resources_78a0 size changed"
        endif
