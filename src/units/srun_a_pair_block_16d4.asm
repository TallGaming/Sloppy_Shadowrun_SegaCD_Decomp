; Shadowrun Sega CD -- SRUN_A.P script-selected word-pair block setup
;
; Canonical [0x16D4,0x1752), runtime $00FF16D4-$00FF1752.
; Entry 12 of the +0x4F82 pointer table, selected by the +0x1F8C/+0x1F9A
; script dispatchers. Preserved +0x314E receives the local block +0x1752;
; carry set returns before the state updates.
;
; On carry clear, set three words through A1 as left by that helper.
; At $FFC49C, zero the first word and read the second word into D1.W.
; Duplicate this zero/saved-word pair into the following 255 entries;
; the original second word is read, not rewritten. Publish overlay state,
; call preserved +0x460E with A2 based on $FFCE8E+$20 and byte-sized
; D0/D1 updates, then clear three state words. Field meanings are unnamed.
; MOVE.W #0, the word counter and long addressing retain exact encodings.

        org     $00ff16d4

local_block             equ     $00ff1752
record_helper           equ     $00ff314e
operand_helper          equ     $00ff460e
pair_block_c49c         equ     $00ffc49c
state_byte_c3eb         equ     $00ffc3eb
overlay_flag_c415       equ     $00ffc415
overlay_flag_c414       equ     $00ffc414
table_base_slot_ce8e    equ     $00ffce8e
state_word_cfaa         equ     $00ffcfaa
state_word_ca66         equ     $00ffca66
state_word_cffe         equ     $00ffcffe

srun_a_pair_block_16d4:
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .set_block
        rts
.set_block:
        move.w  #4,$0038(a1)
        move.w  #2,$0026(a1)
        move.w  #$f800,$003a(a1)
        lea.l   pair_block_c49c.l,a2
        move.w  #$0000,(a2)+
        move.w  (a2)+,d1
        move.w  #$00fe,d4
        clr.w   d0
.copy_pair:
        move.w  d0,(a2)+
        move.w  d1,(a2)+
        dbra    d4,.copy_pair
        ori.b   #3,state_byte_c3eb.l
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_c414.l
        movea.l table_base_slot_ce8e.l,a2
        adda.l  #$00000020,a2
        move.b  #3,d0
        move.b  #2,d1
        bsr.w   operand_helper
        clr.w   state_word_cfaa.l
        clr.w   state_word_ca66.l
        clr.w   state_word_cffe.l
        rts

srun_a_pair_block_16d4_end:
        ifne    srun_a_pair_block_16d4_end-$00ff1752
        fail    "SRUN_A pair block size/layout changed"
        endif
