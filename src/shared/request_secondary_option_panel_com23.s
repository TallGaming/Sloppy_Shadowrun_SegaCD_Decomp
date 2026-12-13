; Use the second display value for the next record menu.
; COM_23.P +$6356

        org     $00ff6356

second_list_value          equ     $00ffc3aa
panel_value                equ     $00ffb860
panel_address              equ     $00ffb858
request_flags              equ     $00ffb852

request_secondary_option_panel_com23:
        move.w    second_list_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
