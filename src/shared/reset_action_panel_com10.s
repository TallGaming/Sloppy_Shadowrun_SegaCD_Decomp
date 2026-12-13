; Reset the selected action fields and request the current record panel.
; COM_10.P +$5BFE

        org     $00ff5bfe

action_index               equ     $00ffc3b8
action_subindex            equ     $00ffc3ba
action_limit               equ     $00ffc3bc
action_state_a             equ     $00ffc3be
action_state_b             equ     $00ffc3c2
action_panel_value         equ     $00ffcf60
panel_value                equ     $00ffc360
panel_address              equ     $00ffc358
request_flags              equ     $00ffc352

reset_action_panel_com10:
        move.b    #$1,action_index.l
        move.b    #$0,action_subindex.l
        move.b    #$d,action_limit.l
        move.l    #$0,action_state_a.l
        move.l    #$0,action_state_b.l
        move.w    action_panel_value.l,panel_value.l
        move.l    #$80200,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
