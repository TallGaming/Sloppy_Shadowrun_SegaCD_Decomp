; Shadowrun (Sega CD, Compile, 1996) -- SRUN_M.PRG startup RAM clear
;
; Canonical identity: SRUN_M.PRG [0x0310, 0x0348), LBA 90
; Runtime range:      $00FF0310-$00FF0348 (PRG load base $00FF0000)
; Entry evidence:      the matched startup initializer at $00FF023C calls it.
;
; The routine zeroes three fixed regions: $00FFBD00 (0x300 words), $00FFC300
; (0x680 words), and Word RAM at $00200000 (0x20 longwords). The names describe
; the accessed storage structurally; their gameplay meanings are unverified.
; DBRA loops are written with the original pre-decrement counts.

        org     $00ff0310

clear_bd00_start        equ     $00ffbd00
clear_c300_start        equ     $00ffc300
clear_word_ram_start    equ     $00200000

startup_ram_clear:
        lea     (clear_bd00_start).l,a0
        move.w  #$02ff,d0
        moveq   #$0,d1
.clear_bd00:
        move.w  d1,(a0)+
        dbra    d0,.clear_bd00

        lea     (clear_c300_start).l,a0
        move.w  #$067f,d0
        moveq   #$0,d1
.clear_c300:
        move.w  d1,(a0)+
        dbra    d0,.clear_c300

        lea     (clear_word_ram_start).l,a0
        move.w  #$001f,d0
        moveq   #$0,d1
.clear_word_ram:
        move.l  d1,(a0)+
        dbra    d0,.clear_word_ram
        rts

startup_ram_clear_end:
        ifne    startup_ram_clear_end-$00ff0348
        fail    "SRUN_M startup RAM clear size/layout changed"
        endif
