; Shadowrun Sega CD -- SRUN_A.P script-selected word-pair publication
;
; Canonical [0x618C,0x61DC), runtime $00FF618C-$00FF61DC.
; Entry 10 of the +0x4F82 pointer table, selected by the indexed script
; dispatchers at +0x1F8C/+0x1F9A. Preserved helper +0x314E receives the
; local block at +0x61DC; carry set returns before any field publication.
;
; On carry clear, publish two overlay flag bytes. Store D0's low word at
; A1+$20, copy that word to D1.W, swap D0's halves and store its new low
; word at A1+$1E. A1 and D0 here are the values left by the helper.
; Then write two global longs and a word, and set bit 3 at $FFC352.
; The field/resource meanings remain unverified. Explicit long addresses,
; immediate widths and the original SWAP preserve the encoding and effects.

        org     $00ff618c

local_block             equ     $00ff61dc
record_helper           equ     $00ff314e
overlay_flag_c415       equ     $00ffc415
overlay_flag_c414       equ     $00ffc414
state_long_c36e         equ     $00ffc36e
state_long_c372         equ     $00ffc372
state_word_c376         equ     $00ffc376
state_byte_c352         equ     $00ffc352

srun_a_paired_words_618c:
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .publish_words
        rts
.publish_words:
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_c414.l
        move.w  d0,$0020(a1)
        move.w  d0,d1
        swap    d0
        move.w  d0,$001e(a1)
        move.l  #$00047000,state_long_c36e.l
        move.l  #$000a0000,state_long_c372.l
        move.w  #$1bff,state_word_c376.l
        bset.b  #3,state_byte_c352.l
        rts

srun_a_paired_words_618c_end:
        ifne    srun_a_paired_words_618c_end-$00ff61dc
        fail    "SRUN_A paired words size/layout changed"
        endif
