; Script slot $6D stores the requested actor mode without scanning the actor pool.
; COM_50.P +$2B10

        org     $00ff2b10

requested_mode          equ     $ffcfc0

com_50_store_actor_mode_6d_2b10:
        move.b  d0,requested_mode.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22122
.done:
        rts
