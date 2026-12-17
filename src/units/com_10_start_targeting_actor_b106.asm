; COM_10.P +$B106. BTL_10 selector four installs the combat actor task.
; The record starts with the grid cell occupied. Bit six also requests a target.

        org     $00ffb106

allocate_actor          equ $00ff3be8
initialize_actor        equ $00ff43ac
occupy_actor_cell       equ $00ff4e6a
choose_target           equ $00ffafe0
actor_task              equ $00ffb13e
actor_data              equ $00ffb240

start_targeting_actor:
        lea     actor_task.l,a1
        bsr.w   allocate_actor
        movea.l a1,a0
        bsr.w   initialize_actor
        move.w  #$100,$22(a0)
        move.l  #actor_data,$34(a0)
        bsr.w   occupy_actor_cell
        btst    #6,7(a0)
        beq.b   .done
        bsr.w   choose_target
        move.l  #actor_task,2(a0)
.done:
        rts
