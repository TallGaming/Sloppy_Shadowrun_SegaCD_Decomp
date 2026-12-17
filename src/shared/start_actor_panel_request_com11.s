; Allocate the panel task and link it to the waiting actor.
; COM_11.P [$5012,$5052)  |  64 bytes  |  entry evidence +$935e

        org      $00ff5012

set_display_request            equ     $00ff01c0
start_panel_task               equ     $00ff2970
panel_descriptor               equ     $00ff2cf2
copy_display_slot              equ     $00ff3474
register_record                equ     $00ff3be8
panel_task                     equ     $00ff5052
panel_state                    equ     $00ffcfac

start_actor_panel_request_com11:
        lea      panel_task.l,a1
        bsr.w    register_record
        bcc.b    .link_child
        rts

        ; A1 is the new panel record. Keep the parent waiting at offset $2C.
.link_child:
        move.l   a0,$30(a1)
        move.b   #$ff,$2c(a0)
        bsr.w    set_display_request
        lea      panel_descriptor.l,a2
        move.b   #$3,d0
        bsr.w    copy_display_slot
        movem.l  a0-a1,-(a7)
        movea.l  a1,a0
        bsr.w    start_panel_task
        movem.l  (a7)+,a0-a1
        clr.w    panel_state.l
        rts
