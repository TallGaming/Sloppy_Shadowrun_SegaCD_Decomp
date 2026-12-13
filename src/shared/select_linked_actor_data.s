; Select a linked actor data pointer and reset the record index.
; Shadowrun script and record logic. Runtime bounds remain unverified.

        org     $00ffbb74

record_table        equ     $00ffce9e

select_linked_actor_data:
        ; D0.W selects a longword. Restore the actor state from byte $59.
        lsl.w   #2,d0
        movea.l record_table.l,a2
        movea.l (a2,d0.w),a2
        move.l  a2,$1e(a0)
        clr.w   $2a(a0)
        move.b  $59(a0),$2d(a0)
        rts
