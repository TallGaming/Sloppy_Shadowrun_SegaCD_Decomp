; Load the initial display value before drawing the record list.
; COM_23.P +$8380

        org     $00ff8380

initial_value              equ     $00ffc38e
panel_value                equ     $00ffb860
panel_address              equ     $00ffb858
request_flags              equ     $00ffb852

request_initial_option_panel_com23:
        move.w    initial_value.l,panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
