; Shadowrun (Sega CD, Compile, 1996) -- SRUN_M.PRG startup data setup
;
; Canonical identity: SRUN_M.PRG [0x0348, 0x0436), LBA 90
; Runtime range:      $00FF0348-$00FF0436 (PRG load base $00FF0000)
; Entry evidence:     BSR.W calls from the startup paths at +0x026A and +0x0294.
;
; This routine copies three ranges from overlay-resident data into RAM, then
; writes fixed values to additional RAM locations. The meanings of the tables
; and destination fields are not established, so labels describe addresses and
; observed operations only.

        org     $00ff0348

startup_bytes_source       equ     $00ff0a6c
startup_words_source       equ     $00ff0b74
startup_flags_source       equ     $00ff0b54

startup_rows_destination  equ     $00ffc200
startup_words_destination equ     $00ffc090
startup_flags_destination equ     $00ffc1d0

ram_ffc04c                 equ     $00ffc04c
ram_ffc050                 equ     $00ffc050
ram_ffc052                 equ     $00ffc052
ram_ffc056                 equ     $00ffc056
ram_ffc058                 equ     $00ffc058
ram_ffc05c                 equ     $00ffc05c
ram_ffc05e                 equ     $00ffc05e
ram_ffc060                 equ     $00ffc060
ram_ffc062                 equ     $00ffc062
ram_ffc1f0                 equ     $00ffc1f0
ram_ffc1f1                 equ     $00ffc1f1
ram_ffc1f2                 equ     $00ffc1f2

startup_data_setup:
        ; Copy four 58-byte rows. Each destination row starts 64 bytes later,
        ; leaving the final six bytes of each 64-byte slot untouched.
        lea.l   (startup_bytes_source).l,a1
        lea.l   (startup_rows_destination).l,a2
        move.w  #$0003,d0
.copy_row:
        movem.l a2,-(a7)
        move.w  #$0039,d1
.copy_row_bytes:
        move.b  (a1)+,(a2)+
        dbra.w  d1,.copy_row_bytes
        movem.l (a7)+,a2
        adda.l  #$00000040,a2
        dbra.w  d0,.copy_row

        ; Clear 80 longwords at the destination used by the word-pair setup.
        lea.l   (startup_words_destination).l,a2
        move.w  #$004f,d6
.clear_startup_words:
        clr.l   (a2)+
        dbra.w  d6,.clear_startup_words

        ; Copy up to 20 word pairs for each of four groups. A $FFFF first word
        ; ends the current group; the destination advances by 80 bytes either way.
        lea.l   (startup_words_source).l,a1
        lea.l   (startup_words_destination).l,a2
        move.w  #$0003,d5
.copy_word_group:
        movem.l a2,-(a7)
        move.w  #$0013,d6
.copy_word_pairs:
        move.w  (a1)+,d0
        cmpi.w  #$ffff,d0
        beq.b   .word_group_done
        move.w  d0,(a2)+
        move.w  (a1)+,(a2)+
        dbra.w  d6,.copy_word_pairs
.word_group_done:
        movem.l (a7)+,a2
        adda.l  #$00000050,a2
        dbra.w  d5,.copy_word_group

        ; Copy 32 bytes from the third overlay-resident range.
        lea.l   (startup_flags_source).l,a1
        lea.l   (startup_flags_destination).l,a2
        move.w  #$001f,d6
.copy_flag_bytes:
        move.b  (a1)+,(a2)+
        dbra.w  d6,.copy_flag_bytes

        ; Write fixed startup values to the remaining RAM locations.
        move.b  #$01,(ram_ffc1f0).l
        move.b  #$ff,(ram_ffc1f1).l
        move.b  #$ff,(ram_ffc1f2).l
        move.w  #$003f,(ram_ffc05e).l
        move.w  #$0007,(ram_ffc050).l
        move.l  #$04fdfffe,(ram_ffc052).l
        move.w  #$0006,(ram_ffc056).l
        move.l  #$00007ffe,(ram_ffc058).l
        move.w  #$07fc,(ram_ffc05c).l
        move.w  #$06de,(ram_ffc060).l
        move.w  #$0003,(ram_ffc062).l
        move.w  #$00ff,(ram_ffc04c).l
        rts

startup_data_setup_end:
        ifne    startup_data_setup_end-$00ff0436
        fail    "SRUN_M startup data setup size/layout changed"
        endif
