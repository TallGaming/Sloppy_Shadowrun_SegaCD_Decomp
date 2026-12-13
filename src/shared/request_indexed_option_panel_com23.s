; Index the record option words by the current display selection.
; COM_23.P +$8440

        org     $00ff8440

option_index               equ     $00ffc2b8
option_words               equ     $00ffc390
panel_value                equ     $00ffb860
panel_address              equ     $00ffb858
request_flags              equ     $00ffb852

request_indexed_option_panel_com23:
        move.w    option_index.l,d0
        lsl.w     #$1,d0
        lea.l     option_words.l,a2
        move.w    (a2,d0.w),panel_value.l
        move.l    #$84400,panel_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$1,request_flags.l
        rts
