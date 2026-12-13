; Set the panel value before building the record bit list.
; COM_23.P +$6294

        org     $00ff6294

first_list_value           equ     $00ffc3a8
panel_value                equ     $00ffb860
panel_address              equ     $00ffb858
request_flags              equ     $00ffb852

request_bit_option_panel_com23:
        move.w    first_list_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
