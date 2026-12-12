; COM_42.P +$6514 | 6 mapped copies.
; The scene state task registers a child and stores the parent at +$30.
; Hold the parent at +$2C while the child callback starts.

        org     $00ff6514

begin_scene_callback     equ     $00ff2e36
create_task              equ     $00ff3608
child_callback           equ     $00ff6540
prepare_child            equ     $00ff71d0

start_linked_scene_record:
        lea.l   child_callback.l,a1
        bsr.w   create_task
        bcc.b   link_parent
        rts

link_parent:
        move.l  a0,$30(a1)
        move.b  #$ff,$2c(a0)
        bsr.w   prepare_child
        movem.l a0-a1,-(a7)
        movea.l a1,a0
        bsr.w   begin_scene_callback
        movem.l (a7)+,a0-a1
        rts
