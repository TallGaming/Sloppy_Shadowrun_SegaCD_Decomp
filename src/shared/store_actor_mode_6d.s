; Script slot $6D stores the requested actor mode without scanning the actor pool.
; COM_10.P +$2B10

        org     $00ff2b10

requested_mode          equ     $ffcfc0

store_actor_mode_6d:
        move.b  d0,requested_mode.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22042
.done:
        rts
