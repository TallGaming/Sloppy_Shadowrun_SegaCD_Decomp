; Update scene-scroll state from the signed horizontal and vertical requests.
; Five mapped entries share the controller. Existing scroll helpers remain separate.
; The routine updates coarse and fine positions, observes limits and clears requests.

        org     $00ff476e

scene_motion_x               equ $00ffc6f8
scene_motion_y               equ $00ffc6fa
scene_scroll_x               equ $00ffc3f8
scene_scroll_y               equ $00ffc3fa
scene_scroll_tile_x          equ $00ffc3f0
scene_scroll_tile_y          equ $00ffc3f2
scene_scroll_tile_x_low      equ $00ffc3f1
scene_scroll_tile_y_low      equ $00ffc3f3
scene_scroll_limit_x         equ $00ffc6fc
scene_scroll_limit_y         equ $00ffc6fe
existing_scroll_negative_y   equ $00ff492c
existing_scroll_positive_y   equ $00ff4968
existing_scroll_negative_x   equ $00ff49b0
existing_scroll_positive_x   equ $00ff49ec

; Choose the horizontal or vertical motion path.
update_scene_scroll_com42:
        tst.w    scene_motion_x.l
        bne.w    update_scene_scroll_horizontal
        tst.w    scene_motion_y.l
        bne.b    update_scene_scroll_vertical
        rts

update_scene_scroll_vertical:
        move.w   scene_motion_y.l,d0
        bpl.b    update_scene_scroll_positive_y_test
        move.b   $76(a0),d2
        sub.b    scene_scroll_tile_y_low.l,d2
        cmpi.b   #$7,d2
        bcc.w    update_scene_scroll_clear_motion

; Mapped entry: update negative vertical motion.
update_scene_scroll_negative_y:
        move.w   scene_scroll_y.l,d1
        beq.w    update_scene_scroll_clear_motion
        add.w    d0,d1
        bpl.b    update_scene_scroll_negative_y_apply
        move.w   scene_scroll_y.l,d0
        neg.w    d0

update_scene_scroll_negative_y_apply:
        add.w    d0,scene_scroll_y.l
        move.w   scene_scroll_y.l,d0
        lsr.w    #$4,d0
        cmp.w    scene_scroll_tile_y.l,d0
        beq.b    update_scene_scroll_negative_y_store
        move.w   d0,scene_scroll_tile_y.l
        bsr.w    existing_scroll_negative_y

update_scene_scroll_negative_y_store:
        move.w   scene_motion_y.l,d0
        add.w    d0,$ffba4e.l
        bra.w    update_scene_scroll_clear_motion

update_scene_scroll_positive_y_test:
        move.b   $76(a0),d2
        sub.b    scene_scroll_tile_y_low.l,d2
        cmpi.b   #$7,d2
        bcs.w    update_scene_scroll_clear_motion

; Mapped entry: update positive vertical motion.
update_scene_scroll_positive_y:
        move.w   scene_scroll_y.l,d1
        cmp.w    scene_scroll_limit_y.l,d1
        beq.w    update_scene_scroll_clear_motion
        add.w    d0,d1
        cmp.w    scene_scroll_limit_y.l,d1
        bls.b    update_scene_scroll_positive_y_apply
        sub.w    scene_scroll_limit_y.l,d1
        move.w   scene_scroll_limit_y.l,d0
        sub.w    scene_scroll_y.l,d0

update_scene_scroll_positive_y_apply:
        add.w    d0,scene_scroll_y.l
        move.w   scene_scroll_y.l,d0
        lsr.w    #$4,d0
        cmp.w    scene_scroll_tile_y.l,d0
        beq.b    update_scene_scroll_positive_y_store
        move.w   d0,scene_scroll_tile_y.l
        bsr.w    existing_scroll_positive_y

update_scene_scroll_positive_y_store:
        move.w   scene_motion_y.l,d0
        add.w    d0,$ffba4e.l
        bra.w    update_scene_scroll_clear_motion

update_scene_scroll_horizontal:
        move.w   scene_motion_x.l,d0
        bpl.b    update_scene_scroll_positive_x_test
        move.b   $75(a0),d2
        sub.b    scene_scroll_tile_x_low.l,d2
        cmpi.b   #$a,d2
        bcc.w    update_scene_scroll_clear_motion

; Mapped entry: update negative horizontal motion.
update_scene_scroll_negative_x:
        move.w   scene_scroll_x.l,d1
        beq.w    update_scene_scroll_clear_motion
        add.w    d0,d1
        bpl.b    update_scene_scroll_negative_x_apply
        move.w   scene_scroll_x.l,d0
        neg.w    d0

update_scene_scroll_negative_x_apply:
        add.w    d0,scene_scroll_x.l
        move.w   scene_scroll_x.l,d0
        lsr.w    #$4,d0
        cmp.w    scene_scroll_tile_x.l,d0
        beq.b    update_scene_scroll_negative_x_store
        move.w   d0,scene_scroll_tile_x.l
        bsr.w    existing_scroll_negative_x

update_scene_scroll_negative_x_store:
        move.w   scene_motion_x.l,d0
        neg.w    d0
        add.w    d0,$ffba9e.l
        bra.w    update_scene_scroll_clear_motion

update_scene_scroll_positive_x_test:
        move.b   $75(a0),d2
        sub.b    scene_scroll_tile_x_low.l,d2
        cmpi.b   #$a,d2
        bcs.w    update_scene_scroll_clear_motion

; Mapped entry: update positive horizontal motion.
update_scene_scroll_positive_x:
        move.w   scene_scroll_x.l,d1
        cmp.w    scene_scroll_limit_x.l,d1
        beq.w    update_scene_scroll_clear_motion
        add.w    d0,d1
        cmp.w    scene_scroll_limit_x.l,d1
        bls.b    update_scene_scroll_positive_x_apply
        sub.w    scene_scroll_limit_x.l,d1
        move.w   scene_scroll_limit_x.l,d0
        sub.w    scene_scroll_x.l,d0

update_scene_scroll_positive_x_apply:
        add.w    d0,scene_scroll_x.l
        move.w   scene_scroll_x.l,d0
        lsr.w    #$4,d0
        cmp.w    scene_scroll_tile_x.l,d0
        beq.b    update_scene_scroll_positive_x_store
        move.w   d0,scene_scroll_tile_x.l
        bsr.w    existing_scroll_positive_x

update_scene_scroll_positive_x_store:
        move.w   scene_motion_x.l,d0
        neg.w    d0
        add.w    d0,$ffba9e.l

; Clear both motion requests before returning.
update_scene_scroll_clear_motion:
        clr.w    scene_motion_x.l
        clr.w    scene_motion_y.l
        rts
