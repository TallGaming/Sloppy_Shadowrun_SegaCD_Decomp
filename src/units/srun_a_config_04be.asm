; SRUN_A.P configuration routine, canonical range [0x04BE,0x0504).
; Called by the matched overlay initializer at $00FF042A.
        org     $00ff04be

routine_ff0504  equ     $00ff0504
config_0        equ     $00ffcd94
config_1        equ     $00ffcd9c
config_2        equ     $00ffcda4
config_3        equ     $00ffcdac
config_4        equ     $00ffcd98
config_5        equ     $00ffcda0
config_6        equ     $00ffcda8
config_7        equ     $00ffcdb0

overlay_configure:
        bsr.w   routine_ff0504
        move.w  #$c804,(config_0).l
        move.w  #$c824,(config_1).l
        move.w  #$c518,(config_2).l
        move.w  #$c214,(config_3).l
        move.w  #$e4c0,(config_4).l
        move.w  #$e480,(config_5).l
        move.w  #$e500,(config_6).l
        move.w  #$e4c0,(config_7).l
        rts

overlay_configure_end:
        ifne    overlay_configure_end-$00ff0504
        fail    "SRUN_A configuration size/layout changed"
        endif
