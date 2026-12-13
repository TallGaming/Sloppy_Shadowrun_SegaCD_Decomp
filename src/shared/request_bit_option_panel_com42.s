; Set the display value before building the first record option list.
; COM_42.P +$66F0

        org     $00ff66f0

first_list_value           equ     $00ffc4a8
panel_value                equ     $00ffb960
panel_address              equ     $00ffb958
request_flags              equ     $00ffb952

request_bit_option_panel_com42:
        move.w    first_list_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
