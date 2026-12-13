; Script slot $6E stores the requested actor mode without scanning the actor pool.
; COM_68.P +$2B76

        org     $00ff2b76

requested_mode          equ     $ffcfc2

com_68_store_actor_mode_6e_2b76:
        move.b  d0,requested_mode.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22468
.done:
        rts
