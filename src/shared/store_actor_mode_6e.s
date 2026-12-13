; Script slot $6E stores the requested actor mode without scanning the actor pool.
; COM_10.P +$2B1A

        org     $00ff2b1a

requested_mode          equ     $ffcfc0

store_actor_mode_6e:
        move.b  d0,requested_mode.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22034
.done:
        rts
