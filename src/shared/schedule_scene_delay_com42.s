; Pass the script argument to the delay task and wait for it to finish.
; COM_42.P +$1A8C

        org     $00ff1a8c

stop_script             equ     $ffba15
script_wait             equ     $ffba14
callback                equ     $ff1ab2
register_task           equ     $ff3608

schedule_scene_delay_com42:
        lea     callback.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:
        move.w  d0,$24(a1)
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
