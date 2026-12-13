; Load the buffered value for the final option list.
; COM_10.P +$535C

        org     $00ff535c

buffered_list_value        equ     $00ffce1e
panel_value                equ     $00ffc360
panel_address              equ     $00ffc358
request_flags              equ     $00ffc352

request_buffered_option_panel_com10:
        move.w    buffered_list_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
