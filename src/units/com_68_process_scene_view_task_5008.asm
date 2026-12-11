; Move the scene view to the selected grid coordinates.
 ; COM_68.P [0x5008,0x506A); the matched setup marks the view pending.
 ; Coordinate bounds and the motion helper remain separate.

        org     $00ff5008

step_scene_view        equ $00ff506a
end_record_task        equ $00ff3edc
scene_update_pending   equ $0021abac

com_68_process_scene_view_task_5008:
        clr.l   $16(a0)
        move.w  $21abae.l,d0
        sub.w   $21ab9e.l,d0
        beq.b   .vertical
        bpl.b   .move_right
        neg.w   d0
        move.l  #$fffe0000,$12(a0)
        bra.b   .step_horizontal
.move_right:
        move.l  #$20000,$12(a0)
.step_horizontal:
        bsr.w   step_scene_view
.vertical:
        clr.l   $12(a0)
        move.w  $21abb0.l,d0
        sub.w   $21aba0.l,d0
        beq.b   .finish
        bpl.b   .move_down
        neg.w   d0
        move.l  #$fffe0000,$16(a0)
        bra.b   .step_vertical
.move_down:
        move.l  #$20000,$16(a0)
.step_vertical:
        bsr.w   step_scene_view
.finish:
        clr.w   scene_update_pending.l
        bra.w   end_record_task
