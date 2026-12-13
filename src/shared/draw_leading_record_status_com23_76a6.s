; Draw the first status bar and fall through to the second record status group.
; COM_23.P +$76A6. 2 copies.

        org     $00ff76a6

leading_status             equ     $00ffc702
draw_record_status_bar     equ     $00ff76ec

draw_leading_record_status_com23_76a6:
        clr.w     d4
        move.b    leading_status.l,d4
        move.w    #$c89e,d5
        bsr.w     draw_record_status_bar
