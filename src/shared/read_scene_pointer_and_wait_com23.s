; Pass a split script address in A1. Stop the script before calling the scene hook.
; COM_23.P +$2590

        org     $00ff2590

script_cursor           equ     $ffb90c
stop_script             equ     $ffb915
wait_handler            equ     $ff1f7e
scene_hook              equ     $ff6526

read_scene_pointer_and_wait_com23:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        move.l  a0,script_cursor.l
        movea.l d0,a1
        move.b  #$ff,stop_script.l
        bsr.w   scene_hook
        bra.w   wait_handler
