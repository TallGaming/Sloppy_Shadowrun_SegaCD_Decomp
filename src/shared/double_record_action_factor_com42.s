; COM_42.P +$9A0A | 6 mapped copies.
; The action calculation consumes twice the current record factor.
; Return the low word in D1.

        org     $00ff9a0a

action_factor            equ     $00ffc4ca

double_record_action_factor:
        move.w  action_factor.l,d1
        lsl.w   #$1,d1
        rts
