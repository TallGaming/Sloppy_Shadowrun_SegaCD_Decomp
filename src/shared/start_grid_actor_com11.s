; COM_11 selectors 0 through 3 register the moving grid actor.
; COM_11.P +$8A8C

        org     $00ff8a8c

step_task               equ     $00ff8ad2
register_task           equ     $00ff3be8
load_actor_high         equ     $00ff43ac
load_actor_low          equ     $00ff4348
append_slot             equ     $00ff91f6
refresh_record          equ     $00ff3efa

start_grid_actor_com11:
        lea     step_task.l,a1
        bsr.w   register_task
        movea.l a1,a0
        cmpi.b  #4,5(a2)
        bcs.b   .low
        bsr.w   load_actor_high
        bra.b   .initialize
.low:
        bsr.w   load_actor_low
.initialize:
        move.w  #$a3c0,6(a0)
        move.w  #$0100,$22(a0)
        move.l  #$ff9efc,$34(a0)
        addq.w  #1,$21ac10.l
        bsr.w   append_slot
        bsr.w   refresh_record
        rts
