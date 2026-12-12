; Pack the selected record status into bits 4 through 7 of the panel command.
; COM_23.P +$73CE, COM_24.P +$73CE

        org     $00ff73ce

queue_status_code       equ     $00ff36da

queue_record_status_code_9103_com23:
        move.w  $1c(a0),d0
        lsl.w   #4,d0
        ori.w   #$9103,d0
        bra.w   queue_status_code
