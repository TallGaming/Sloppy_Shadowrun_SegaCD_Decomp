; Command 2 passes D0 to the matched script delay callback in COM_11.
; COM_11.P +$17D6

        org     $00ff17d6

resume_after_delay      equ     $00ff17f4
register_task           equ     $00ff3be8

schedule_script_delay_com11:
        lea     resume_after_delay.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:
        move.w  d0,$24(a1)
        move.w  #$ffff,$ffc414.l
        rts
