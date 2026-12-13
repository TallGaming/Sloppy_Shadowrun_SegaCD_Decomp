; Script slot $6E stores the requested actor mode without scanning the actor pool.
; COM_50.P +$2B1A

        org     $00ff2b1a

requested_mode          equ     $ffcfc0

com_50_store_actor_mode_6e_2b1a:
        move.b  d0,requested_mode.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22114
.done:
        rts
