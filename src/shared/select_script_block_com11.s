; Observed COM_11 command $5C selects the middle of three script word blocks.
; COM_11.P +$1D62

        org     $00ff1d62

middle_block            equ     $00ffcefc
read_script_word_block  equ     $00ff1d76

select_script_block_com11:
        lea     middle_block.l,a3
        bra.w   read_script_word_block
