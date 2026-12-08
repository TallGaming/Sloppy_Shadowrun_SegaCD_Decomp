; Shadowrun Sega CD -- load one selected Word RAM block
;
; Canonical spans: SRUN_A.P [0x9082,0x90C2), SRUN_M.PRG [0x74BC,0x74FC).
; Select a Word RAM bank with $FFCF54 and a $600-byte block with $FFCED4.
; A zero first word returns carry set. Otherwise copy $300 words to $FFBD00
; and return carry clear. The matched SRUN_A continuation at +0x7F08 calls it.

        org     $00ff9082

word_ram_bank_zero      equ     $0020a400
word_ram_bank_other     equ     $00230000
bank_selector           equ     $00ffcf54
block_selector          equ     $00ffced4
block_destination       equ     $00ffbd00

load_selected_word_ram_block:
        lea.l   word_ram_bank_zero.l,a1
        tst.w   bank_selector.l
        beq.b   .select_block
        lea.l   word_ram_bank_other.l,a1
.select_block:
        move.w  block_selector.l,d0
        mulu.w  #$0600,d0
        adda.l  d0,a1
        tst.w   (a1)
        bne.b   .copy_block
        ori.w   #1,sr
        rts

.copy_block:
        lea.l   block_destination.l,a2
        move.w  #$02ff,d6
.copy_word:
        move.w  (a1)+,(a2)+
        dbra    d6,.copy_word
        andi.w  #$fffe,sr
        rts

load_selected_word_ram_block_end:
        ifne    load_selected_word_ram_block_end-load_selected_word_ram_block-$40
        fail    "selected Word RAM block loader size changed"
        endif
