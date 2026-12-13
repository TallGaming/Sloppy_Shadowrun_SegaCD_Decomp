; Read the two long arguments and reset the choice type before starting the option task.
; COM_23.P +$1F30

        org     $00ff1f30

script_cursor           equ     $ffb90c
first_option            equ     $ffc6a0
second_option           equ     $ffc6a4
choice_type             equ     $ffc3a4
start_options           equ     $ff8226

prepare_script_options_com23:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        move.l  (a0)+,d1
        move.l  a0,script_cursor.l
        move.l  d0,first_option.l
        move.l  d1,second_option.l
        clr.w   choice_type.l
        bra.w   start_options
