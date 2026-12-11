; Queue a selected record-option command.
 ; COM_23.P [0x6516,0x6526); 16 bytes in two overlays.
 ; The matched action-option task supplies this field.
 ; The queue helper remains outside this source.

        org     $00ff6516

selected_record_option  equ $00ffc61a
queue_option_code       equ $00ff36da

queue_second_record_option_code_9202_com23_6516:
        move.w  selected_record_option.l,d0
        lsl.w   #4,d0
        ori.w   #$9202,d0
        bra.w   queue_option_code
