; Pass a split script address in A1. The hook returns directly in these overlays.
; COM_42.P +$238E

        org     $00ff238e

script_cursor           equ     $ffba0c
stop_script             equ     $ffba15
wait_handler            equ     $ff1f0a
scene_hook              equ     $ff6984

read_scene_pointer_and_wait:
        movea.l script_cursor.l,a0
        swap    d0
        move.w  (a0)+,d0
        move.l  a0,script_cursor.l
        movea.l d0,a1
        move.b  #$ff,stop_script.l
        bsr.w   scene_hook
        bra.w   wait_handler
