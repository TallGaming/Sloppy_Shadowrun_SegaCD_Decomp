; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X.P startup command setup
;
; Canonical identity: SRUN_X.P [0x0298, 0x0302), LBA 4672
; Runtime range:      $00FF0298-$00FF0302 (overlay load base $00FF0000)
; Entry evidence:      SRUN_X session initialization calls $00FF0298 at $00FF027C.
;
; The routine calls the local entry at $00FF3202, writes three byte values and
; two literal longwords into the Word-RAM area at $00200066-$00200073, and
; repeats that sequence. It then writes $C000 to $00FFCED8 and returns. The
; meaning of the values and the $DDDDDDDD literals is not established here.

        org     $00ff0298

local_entry_3202         equ     $00ff3202
wordram_byte_200066      equ     $00200066
wordram_byte_200068      equ     $00200068
wordram_byte_20006a      equ     $0020006a
wordram_long_20006c      equ     $0020006c
wordram_long_200070      equ     $00200070
session_word_ffced8      equ     $00ffced8

srun_x_startup_command_setup:
        ; Run the local helper before the first parameter setup pass.
        bsr.w   local_entry_3202
        move.b  #$01,(wordram_byte_200066).l
        move.b  #$0d,(wordram_byte_200068).l
        move.b  #$0f,(wordram_byte_20006a).l
        move.l  #$dddddddd,(wordram_long_20006c).l
        move.l  #$dddddddd,(wordram_long_200070).l

        ; Run the same helper before writing the parameter values again.
        bsr.w   local_entry_3202
        move.b  #$01,(wordram_byte_200066).l
        move.b  #$0d,(wordram_byte_200068).l
        move.b  #$0f,(wordram_byte_20006a).l
        move.l  #$dddddddd,(wordram_long_20006c).l
        move.l  #$dddddddd,(wordram_long_200070).l

        move.w  #$c000,(session_word_ffced8).l
        rts

srun_x_startup_command_setup_end:
        ifne    srun_x_startup_command_setup_end-$00ff0302
        fail    "SRUN_X startup command setup size/layout changed"
        endif
