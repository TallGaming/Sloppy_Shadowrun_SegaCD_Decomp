; Use the selected record value for the second list.
; COM_10.P +$5294

        org     $00ff5294

selected_list_value        equ     $00ffce30
panel_value                equ     $00ffc360
panel_address              equ     $00ffc358
request_flags              equ     $00ffc352

request_selected_option_panel_com10:
        move.w    selected_list_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
