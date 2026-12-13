; Pass the script offset and the row list at offset plus $3E to the choice task.
; COM_42.P +$29B0

        org     $00ff29b0

stop_script             equ     $ffba15
script_wait             equ     $ffba14
row_task                equ     $ff29ee
register_task           equ     $ff3608
prepare_choice          equ     $ff2bee

start_scene_row_choice:
        lea     row_task.l,a1
        bsr.w   register_task
        bcc.b   .start
        rts
.start:
        move.b  #$ff,script_wait.l
        move.b  #$ff,stop_script.l
        move.w  d0,$a(a1)
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        addi.l  #$3e,d0
        move.l  d0,$e(a1)
        bsr.w   prepare_choice
        rts
