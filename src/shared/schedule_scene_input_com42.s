; Pass the script argument to the input task and wait for it to finish.
; COM_42.P +$1AC0

        org     $00ff1ac0

stop_script             equ     $ffba15
script_wait             equ     $ffba14
callback                equ     $ff1ae6
register_task           equ     $ff3608

schedule_scene_input_com42:
        lea     callback.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:
        move.w  d0,$2c(a1)
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
