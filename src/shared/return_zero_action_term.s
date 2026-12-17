; Two action calculations share this zero term.
; COM_23/24 use +$8D4E and +$8DBA. COM_42/43/44 use +$99DE and +$9A4A.
; COM_53/54/74 use +$9B4E and +$9BBA.
; The first caller adds D1.W to the running total in D2.
; The second adds it to the actor value in D0 and also serves the detail panel.
; Only the low word is cleared. The upper half of D1 is unchanged.

        org     $00ff8d4e

return_zero_action_term:
        clr.w   d1
        rts
