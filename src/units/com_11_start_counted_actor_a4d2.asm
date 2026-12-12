; Selector 4 installs its state callback and increments the actor count.
; COM_11.P +$A4D2

        org     $00ffa4d2

actor_callback          equ     $00ffa502
actor_sequence          equ     $00ffa586
register_task           equ     $00ff3be8
load_actor              equ     $00ff43ac
prepare_actor           equ     $00ff4e6a
initialize_actor        equ     $00ffb10e

com_11_start_counted_actor_a4d2:
        lea     actor_callback.l,a1
        bsr.w   register_task
        movea.l a1,a0
        bsr.w   load_actor
        move.w  #$0100,$22(a0)
        move.l  #actor_sequence,$34(a0)
        movea.l a0,a1
        bsr.w   prepare_actor
        bsr.w   initialize_actor
        addq.w  #1,$21ac0e.l
        rts
