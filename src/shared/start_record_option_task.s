; Register the record option task at +$824A. Set both flags only on success.
; COM_23.P +$8226, COM_24.P +$8226

        org     $00ff8226

record_option_task      equ     $00ff824a
register_task           equ     $00ff3064

start_record_option_task:
        lea     record_option_task.l,a1
        bsr.w   register_task
        bcc.b   .ready
        rts
.ready:
        move.b  #$ff,$00ffb915.l
        move.b  #$ff,$00ffb914.l
        rts
