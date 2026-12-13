; Leave the cursor on the argument and post the scene command word.
; COM_42.P +$299A

        org     $00ff299a

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
queue_word              equ     $ff3c7c

stop_script_and_queue_com42:
        subq.l  #2,script_cursor.l
        move.b  #$ff,stop_script.l
        move.w  #$8400,d0
        bra.w   queue_word
