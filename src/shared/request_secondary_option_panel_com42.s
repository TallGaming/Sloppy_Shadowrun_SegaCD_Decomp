; Set the panel value for the second record choice.
; COM_42.P +$67B2

        org     $00ff67b2

second_list_value          equ     $00ffc4aa
panel_value                equ     $00ffb960
panel_address              equ     $00ffb958
request_flags              equ     $00ffb952

request_secondary_option_panel_com42:
        move.w    second_list_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
