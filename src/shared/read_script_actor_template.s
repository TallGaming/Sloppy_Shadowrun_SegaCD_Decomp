; Move back to the argument before reading the actor template.
; COM_10.P +$2454

        org     $00ff2454

script_cursor           equ     $ffc40c
read_template           equ     $ff4348

read_script_actor_template:
        subq.l  #2,script_cursor.l
        bsr.w   read_template
        rts
