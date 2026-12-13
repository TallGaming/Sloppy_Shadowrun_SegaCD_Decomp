; Register the input wait and read the timeout only when a task is available.
; COM_42.P +$1B00

        org     $00ff1b00

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
script_wait             equ     $ffba14
input_wait              equ     $ff1b36
register_task           equ     $ff3608

start_input_timeout_com42:
        lea     input_wait.l,a1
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
