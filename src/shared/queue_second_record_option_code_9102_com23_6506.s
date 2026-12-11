; Queue a selected record-option command.
 ; COM_23.P [0x6506,0x6516); 16 bytes in two overlays.
 ; The matched action-option task supplies this field.
 ; The queue helper remains outside this source.

        org     $00ff6506

selected_record_option  equ $00ffc61a
queue_option_code       equ $00ff36da

queue_second_record_option_code_9102_com23_6506:
        move.w  selected_record_option.l,d0
        lsl.w   #4,d0
        ori.w   #$9102,d0
        bra.w   queue_option_code
