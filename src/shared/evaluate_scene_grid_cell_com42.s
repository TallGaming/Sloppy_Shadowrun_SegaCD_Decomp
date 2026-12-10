; Evaluate a proposed scene-grid cell for the matched record-motion controller.
; Bounds, cell values and a flag word select a result and an optional pending step.
; Carry reports the result. The scene-grid resource and tables remain separate.

        org     $00ff85a2

scene_grid_width             equ $00ffc3f4
scene_grid_height            equ $00ffc3f6
scene_grid_cells             equ $0022c000
scene_grid_current_value     equ $00ffc700
scene_pending_step           equ $00ffc772
scene_cell_flags             equ $00ffb578

; Check coordinates and find the corresponding scene-grid cell.
evaluate_scene_grid_cell_com42:
        movem.l  d0-d1,-(a7)
        clr.w    scene_pending_step.l
        cmpi.b   #$ff,d0
        beq.w    evaluate_scene_grid_cell_reject
        cmp.w    scene_grid_width.l,d0
        bcc.w    evaluate_scene_grid_cell_reject
        cmpi.b   #$ff,d1
        beq.w    evaluate_scene_grid_cell_reject
        cmp.w    scene_grid_height.l,d1
        bcc.w    evaluate_scene_grid_cell_reject
        andi.l   #$ff,d0
        andi.l   #$ff,d1
        move.w   scene_grid_width.l,d2
        lsl.w    #$1,d2
        mulu.w   d2,d1
        lsl.l    #$1,d0
        add.l    d1,d0
        lea.l    scene_grid_cells.l,a1
        adda.l   d0,a1
        cmpi.b   #$5,(a1)
        bcs.b    evaluate_scene_grid_cell_accept
        cmpi.b   #$80,(a1)
        bcc.b    evaluate_scene_grid_cell_reject
        cmpi.b   #$40,(a1)
        bcc.b    evaluate_scene_grid_cell_flagged
        clr.w    d0
        move.b   (a1),d0
        cmp.w    scene_grid_current_value.l,d0
        beq.b    evaluate_scene_grid_cell_reject
        move.w   d0,scene_grid_current_value.l
        move.w   #$ffff,scene_pending_step.l
        bra.w    evaluate_scene_grid_cell_reject

; Report an accepted cell with carry clear.
evaluate_scene_grid_cell_accept:
        movem.l  (a7)+,d0-d1
        andi.w   #$fffe,sr
        rts

; Report a rejected cell with carry set.
evaluate_scene_grid_cell_reject:
        movem.l  (a7)+,d0-d1
        ori.w    #$1,sr
        rts

; Update the flag word and selected value for flagged cells.
evaluate_scene_grid_cell_flagged:
        move.b   (a1),d1
        cmpi.b   #$60,d1
        bcc.b    evaluate_scene_grid_cell_high_value
        subi.b   #$40,d1
        move.l   scene_cell_flags.l,d2
        btst     d1,d2
        bne.b    evaluate_scene_grid_cell_flag_result
        bset     d1,d2
        move.l   d2,scene_cell_flags.l
        clr.w    d0
        move.b   (a1),d0
        move.w   d0,scene_grid_current_value.l
        move.w   #$ffff,scene_pending_step.l

evaluate_scene_grid_cell_flag_result:
        cmpi.b   #$10,d1
        bcc.b    evaluate_scene_grid_cell_accept
        bra.b    evaluate_scene_grid_cell_reject

; Handle the alternate high-value cell range.
evaluate_scene_grid_cell_high_value:
        subi.b   #$60,d1
        clr.w    d0
        move.b   (a1),d0
        cmp.w    scene_grid_current_value.l,d0
        beq.b    evaluate_scene_grid_cell_flag_result
        move.w   d0,scene_grid_current_value.l
        move.w   #$ffff,scene_pending_step.l
        bra.b    evaluate_scene_grid_cell_flag_result
