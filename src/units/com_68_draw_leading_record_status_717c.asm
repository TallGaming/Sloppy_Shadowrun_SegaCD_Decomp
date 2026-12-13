; Draw the first status bar and continue into the matched record group.
; COM_68.P +$717C. 1 copy.

        org     $00ff717c

leading_status             equ     $00ffcf8e
draw_record_status_bar     equ     $00ff71c2

com_68_draw_leading_record_status_717c:
        clr.w     d4
        move.b    leading_status.l,d4
        move.w    #$c89e,d5
        bsr.w     draw_record_status_bar
