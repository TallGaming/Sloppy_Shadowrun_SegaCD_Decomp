; Update the scene scroll from a record and motion state.
; COM_23.P [0x420E,0x43CC); 446 bytes in 2 overlays.
; COM_23 and COM_24 have the same five mapped entry points. The main
; entry is called at +$801A after the record motion words are published.
; The four labeled internal entries also receive branches from +$41F8,
; +$41FC, +$4206 and +$420A. They use the existing D0 and record A0.
; The routine updates the view coordinates and calls existing row/column
; helpers. Grid bounds and helper effects are not established.

        org     $00ff420e

motion_x                     equ     $00ffc5f8
motion_y                     equ     $00ffc5fa
view_x_limit                 equ     $00ffc5fc
view_y_limit                 equ     $00ffc5fe
view_cell_x                  equ     $00ffc2f0
view_cell_x_low              equ     $00ffc2f1
view_cell_y                  equ     $00ffc2f2
view_cell_y_low              equ     $00ffc2f3
view_x                       equ     $00ffc2f8
view_y                       equ     $00ffc2fa
scroll_accumulator_y         equ     $00ffb94e
scroll_accumulator_x         equ     $00ffb99e
refresh_negative_y           equ     $00ff43cc
refresh_positive_y           equ     $00ff4408
refresh_negative_x           equ     $00ff4450
refresh_positive_x           equ     $00ff448c

update_record_scene_scroll:
        ; Select the horizontal or vertical motion path.
        tst.w     motion_x.l
        bne.w     update_record_scene_scroll_horizontal_direction
        tst.w     motion_y.l
        bne.b     update_record_scene_scroll_vertical_direction
        rts
update_record_scene_scroll_vertical_direction:
        move.w    motion_y.l,d0
        bpl.b     update_record_scene_scroll_vertical_positive
        move.b    $76(a0),d2
        sub.b     view_cell_y_low.l,d2
        cmpi.b    #$7,d2
        bcc.w     update_record_scene_scroll_clear_motion
update_record_scene_scroll_vertical_negative_entry:
        ; Mapped alternate entry: continue the negative Y path with D0 set.
        move.w    view_y.l,d1
        beq.w     update_record_scene_scroll_clear_motion
        add.w     d0,d1
        bpl.b     update_record_scene_scroll_apply_negative_y
        move.w    view_y.l,d0
        neg.w     d0
update_record_scene_scroll_apply_negative_y:
        add.w     d0,view_y.l
        move.w    view_y.l,d0
        lsr.w     #$4,d0
        cmp.w     view_cell_y.l,d0
        beq.b     update_record_scene_scroll_finish_negative_y
        move.w    d0,view_cell_y.l
        bsr.w     refresh_negative_y
update_record_scene_scroll_finish_negative_y:
        move.w    motion_y.l,d0
        add.w     d0,scroll_accumulator_y.l
        bra.w     update_record_scene_scroll_clear_motion
update_record_scene_scroll_vertical_positive:
        move.b    $76(a0),d2
        sub.b     view_cell_y_low.l,d2
        cmpi.b    #$7,d2
        bcs.w     update_record_scene_scroll_clear_motion
update_record_scene_scroll_vertical_positive_entry:
        ; Mapped alternate entry: continue the positive Y path with D0 set.
        move.w    view_y.l,d1
        cmp.w     view_y_limit.l,d1
        beq.w     update_record_scene_scroll_clear_motion
        add.w     d0,d1
        cmp.w     view_y_limit.l,d1
        bls.b     update_record_scene_scroll_apply_positive_y
        sub.w     view_y_limit.l,d1
        move.w    view_y_limit.l,d0
        sub.w     view_y.l,d0
update_record_scene_scroll_apply_positive_y:
        add.w     d0,view_y.l
        move.w    view_y.l,d0
        lsr.w     #$4,d0
        cmp.w     view_cell_y.l,d0
        beq.b     update_record_scene_scroll_finish_positive_y
        move.w    d0,view_cell_y.l
        bsr.w     refresh_positive_y
update_record_scene_scroll_finish_positive_y:
        move.w    motion_y.l,d0
        add.w     d0,scroll_accumulator_y.l
        bra.w     update_record_scene_scroll_clear_motion
update_record_scene_scroll_horizontal_direction:
        move.w    motion_x.l,d0
        bpl.b     update_record_scene_scroll_horizontal_positive
        move.b    $75(a0),d2
        sub.b     view_cell_x_low.l,d2
        cmpi.b    #$a,d2
        bcc.w     update_record_scene_scroll_clear_motion
update_record_scene_scroll_horizontal_negative_entry:
        ; Mapped alternate entry: continue the negative X path with D0 set.
        move.w    view_x.l,d1
        beq.w     update_record_scene_scroll_clear_motion
        add.w     d0,d1
        bpl.b     update_record_scene_scroll_apply_negative_x
        move.w    view_x.l,d0
        neg.w     d0
update_record_scene_scroll_apply_negative_x:
        add.w     d0,view_x.l
        move.w    view_x.l,d0
        lsr.w     #$4,d0
        cmp.w     view_cell_x.l,d0
        beq.b     update_record_scene_scroll_finish_negative_x
        move.w    d0,view_cell_x.l
        bsr.w     refresh_negative_x
update_record_scene_scroll_finish_negative_x:
        move.w    motion_x.l,d0
        neg.w     d0
        add.w     d0,scroll_accumulator_x.l
        bra.w     update_record_scene_scroll_clear_motion
update_record_scene_scroll_horizontal_positive:
        move.b    $75(a0),d2
        sub.b     view_cell_x_low.l,d2
        cmpi.b    #$a,d2
        bcs.w     update_record_scene_scroll_clear_motion
update_record_scene_scroll_horizontal_positive_entry:
        ; Mapped alternate entry: continue the positive X path with D0 set.
        move.w    view_x.l,d1
        cmp.w     view_x_limit.l,d1
        beq.w     update_record_scene_scroll_clear_motion
        add.w     d0,d1
        cmp.w     view_x_limit.l,d1
        bls.b     update_record_scene_scroll_apply_positive_x
        sub.w     view_x_limit.l,d1
        move.w    view_x_limit.l,d0
        sub.w     view_x.l,d0
update_record_scene_scroll_apply_positive_x:
        add.w     d0,view_x.l
        move.w    view_x.l,d0
        lsr.w     #$4,d0
        cmp.w     view_cell_x.l,d0
        beq.b     update_record_scene_scroll_finish_positive_x
        move.w    d0,view_cell_x.l
        bsr.w     refresh_positive_x
update_record_scene_scroll_finish_positive_x:
        move.w    motion_x.l,d0
        neg.w     d0
        add.w     d0,scroll_accumulator_x.l
update_record_scene_scroll_clear_motion:
        ; Clear the motion words after updating the view.
        clr.w     motion_x.l
        clr.w     motion_y.l
        rts

update_record_scene_scroll_end:
        ifne    update_record_scene_scroll_end-update_record_scene_scroll-$1be
        fail    "update_record_scene_scroll size changed"
        endif
