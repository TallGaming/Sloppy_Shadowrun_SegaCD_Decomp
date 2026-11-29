; Shadowrun (Sega CD, Compile, 1996) -- COM_68.P module startup initialization
;
; Canonical identity: COM_68.P [0x0126, 0x01D2), LBA 4522
; Runtime range:      $00FF0126-$00FF01D2 (overlay load base $00FF0000)
; Entry evidence:      the COM_68 startup path calls $00FF0126 at +0x0040.
;
; This entry selects one word from a local table, initializes shared state,
; calls existing local helpers, writes a group of fixed words, and clears 723
; words beginning at $0021A800. Register and table meanings are unverified.
; The helper bodies are outside this source unit and remain unchanged.

        org     $00ff0126

startup_selector_ffbd08      equ     $00ffbd08
startup_long_ffc3a2           equ     $00ffc3a2
startup_word_table_ffa486    equ     $00ffa486
startup_word_ffc354          equ     $00ffc354
startup_word_ffc356          equ     $00ffc356
startup_long_ffc358          equ     $00ffc358
startup_flag_ffc352          equ     $00ffc352
startup_word_ffc422          equ     $00ffc422
startup_word_ffc448          equ     $00ffc448
startup_word_ffc3ac          equ     $00ffc3ac
startup_word_ffcd9c          equ     $00ffcd9c
startup_word_ffcda0          equ     $00ffcda0
startup_word_ffcda4          equ     $00ffcda4
startup_word_ffcda8          equ     $00ffcda8
startup_word_ffcdac          equ     $00ffcdac
startup_word_ffcdb0          equ     $00ffcdb0
startup_word_ffc44a          equ     $00ffc44a
clear_region_0021a800        equ     $0021a800

startup_helper_0236           equ     $00ff0236
startup_helper_31d0           equ     $00ff31d0
startup_helper_00ea           equ     $00ff00ea
startup_helper_15bc           equ     $00ff15bc
startup_helper_3d74           equ     $00ff3d74
startup_helper_0208           equ     $00ff0208

com_68_startup_initialization:
        move.l  #$00047000,(startup_long_ffc3a2).l
        move.w  (startup_selector_ffbd08).l,d0
        lsl.w   #1,d0
        lea.l   (startup_word_table_ffa486).l,a1
        move.w  (a1,d0.w),(startup_word_ffc354).l
        move.w  #$0000,(startup_word_ffc356).l
        move.l  #$00090000,(startup_long_ffc358).l
        bset.b  #0,(startup_flag_ffc352).l
        move.w  #$ffff,(startup_word_ffc422).l

        ; Continue through existing module helpers without reconstructing them.
        bsr.w   startup_helper_0236
        bsr.w   startup_helper_31d0
        bsr.w   startup_helper_00ea
        bsr.w   startup_helper_15bc
        bsr.w   startup_helper_3d74

        move.w  (startup_word_ffc448).l,(startup_word_ffc3ac).l
        move.w  #$c104,(startup_word_ffcd9c).l
        move.w  #$e280,(startup_word_ffcda0).l
        move.w  #$c20c,(startup_word_ffcda4).l
        move.w  #$e4c0,(startup_word_ffcda8).l
        move.w  #$c20c,(startup_word_ffcdac).l
        move.w  #$e4c0,(startup_word_ffcdb0).l
        clr.w   (startup_word_ffc44a).l
        bsr.w   startup_helper_0208

        ; DBRA with #$02D2 clears 723 words, including the first iteration.
        lea.l   (clear_region_0021a800).l,a1
        move.w  #$02d2,d0
.clear_region:
        clr.w   (a1)+
        dbra.w  d0,.clear_region
        rts

com_68_startup_initialization_end:
        ifne    com_68_startup_initialization_end-$00ff01d2
        fail    "COM_68 startup initialization size/layout changed"
        endif
