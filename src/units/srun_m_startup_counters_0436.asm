; Shadowrun (Sega CD, Compile, 1996) -- SRUN_M.PRG startup counter initialization
;
; Canonical identity: SRUN_M.PRG [0x0436, 0x0458), LBA 90
; Runtime range:      $00FF0436-$00FF0458 (PRG load base $00FF0000)
; Entry evidence:      the startup initializer at $FF0052 calls it, and the next
;                      direct-call target starts at $FF0458.
;
; The routine stores a 32-bit 10000 and two small word counters, then clears a
; word. The names describe the accessed storage structurally; their gameplay
; meanings are unverified.

        org     $00ff0436

bd28_value      equ     $00ffbd28
bd2c_value      equ     $00ffbd2c
bd2e_value      equ     $00ffbd2e
bd22_value      equ     $00ffbd22

startup_counter_init:
        move.l  #$00002710,(bd28_value).l
        move.w  #$0003,(bd2c_value).l
        move.w  #$0001,(bd2e_value).l
        clr.w   (bd22_value).l
        rts

startup_counter_init_end:
        ifne    startup_counter_init_end-$00ff0458
        fail    "SRUN_M startup counter initialization size/layout changed"
        endif
