; Register the input callback before saving the selected input and timeout.
; COM_23.P +$1B04

        org     $00ff1b04

script_cursor           equ     $ffb90c
stop_script             equ     $ffb915
script_wait             equ     $ffb914
input_task              equ     $ff1b3a
register_task           equ     $ff3064

start_input_timeout_com23:
        lea     input_task.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:
        move.w  d0,$2c(a1)
        movea.l script_cursor.l,a2
        move.w  (a2)+,$26(a1)
        move.l  a2,script_cursor.l
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
