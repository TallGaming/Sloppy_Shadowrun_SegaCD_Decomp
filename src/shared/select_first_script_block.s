; Pass the first block to the common script command.
; COM_10.P +$1D58

        org     $00ff1d58

script_block            equ     $ffcedc
select_block            equ     $ff1d76

select_first_script_block:
        lea     script_block.l,a3
        bra.w   select_block
