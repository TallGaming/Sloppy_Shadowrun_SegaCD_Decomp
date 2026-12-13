; Pass the third block to the common script command.
; COM_10.P +$1D6C

        org     $00ff1d6c

script_block            equ     $ffcf1c
select_block            equ     $ff1d76

select_third_script_block:
        lea     script_block.l,a3
        bra.w   select_block
