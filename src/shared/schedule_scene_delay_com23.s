; Pass the script argument to the delay task and wait for it to finish.
; COM_23.P +$1A90

        org     $00ff1a90

stop_script             equ     $ffb915
script_wait             equ     $ffb914
callback                equ     $ff1ab6
register_task           equ     $ff3064

schedule_scene_delay_com23:
        lea     callback.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:
        move.w  d0,$24(a1)
        move.b  #$ff,stop_script.l
        move.b  #$ff,script_wait.l
        rts
