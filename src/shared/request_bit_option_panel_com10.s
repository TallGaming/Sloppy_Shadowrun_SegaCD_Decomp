; Use the bit list value before building the first record list.
; COM_10.P +$51D6

        org     $00ff51d6

bit_list_value             equ     $00ffce2e
panel_value                equ     $00ffc360
panel_address              equ     $00ffc358
request_flags              equ     $00ffc352

request_bit_option_panel_com10:
        move.w    bit_list_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
