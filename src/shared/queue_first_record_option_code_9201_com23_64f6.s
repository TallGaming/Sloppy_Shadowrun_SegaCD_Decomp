; Queue a selected record-option command.
 ; COM_23.P [0x64F6,0x6506); 16 bytes in two overlays.
 ; The matched action-option task supplies this field.
 ; The queue helper remains outside this source.

        org     $00ff64f6

selected_record_option  equ $00ffc618
queue_option_code       equ $00ff36da

queue_first_record_option_code_9201_com23_64f6:
        move.w  selected_record_option.l,d0
        lsl.w   #4,d0
        ori.w   #$9201,d0
        bra.w   queue_option_code
