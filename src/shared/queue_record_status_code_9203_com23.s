; Pack the selected record status into bits 4 through 7 of the panel command.
; COM_23.P +$73DC, COM_24.P +$73DC

        org     $00ff73dc

queue_status_code       equ     $00ff36da

queue_record_status_code_9203_com23:
        move.w  $1c(a0),d0
        lsl.w   #4,d0
        ori.w   #$9203,d0
        bra.w   queue_status_code
