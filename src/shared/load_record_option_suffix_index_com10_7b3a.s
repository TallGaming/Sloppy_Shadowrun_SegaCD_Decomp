; Zero-extend the option index in D1 and fall through to the record suffix lookup.
; COM_10.P +$7B3A. 32 copies.

        org     $00ff7b3a

option_index               equ     $0021ab03

load_record_option_suffix_index_com10_7b3a:
        clr.w     d1
        move.b    option_index.l,d1
