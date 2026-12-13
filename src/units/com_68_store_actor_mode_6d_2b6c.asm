; Script slot $6D stores the requested actor mode without scanning the actor pool.
; COM_68.P +$2B6C

        org     $00ff2b6c

requested_mode          equ     $ffcfc2

com_68_store_actor_mode_6d_2b6c:
        move.b  d0,requested_mode.l
        bra.w   .done

; Preserve all intervening code and data. Only the return belongs here.
        ds.b    22476
.done:
        rts
