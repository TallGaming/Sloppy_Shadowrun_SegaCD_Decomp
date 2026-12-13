; Save the selected input and read its timeout before suspending the script.
; COM_10.P +$183A

        org     $00ff183a

script_cursor           equ     $ffc40c
input_task              equ     $ff1868
register_task           equ     $ff3be8
script_wait             equ     $ffc414

start_input_timeout:
        lea     input_task.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:
        move.w  d0,$2c(a1)
        movea.l script_cursor.l,a2
        move.w  (a2)+,$26(a1)
        move.l  a2,script_cursor.l
        move.w  #$ffff,script_wait.l
        rts
