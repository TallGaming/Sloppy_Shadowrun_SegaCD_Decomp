; Script slot $6E writes the requested mode and joins the common return.
; SRUN_M.PRG +$321C

        org     $00ff321c

requested_mode          equ     $ffcfc0

srun_m_store_actor_mode_6e_321c:
        move.b  d0,requested_mode.l
        bra.w   .done

; The neighboring mode commands branch to this return as well.
        ds.b    8034
.done:
        rts
