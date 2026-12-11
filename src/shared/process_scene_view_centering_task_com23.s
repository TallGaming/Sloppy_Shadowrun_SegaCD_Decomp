; Center the scene view on both coordinates in COM_23/24 overlays.
; COM_23.P [0x5C48,0x5CB6); 110 bytes in two overlays.
; The matched setup starts this task. The movement helper remains separate.

        org     $00ff5c48

target_column                   equ $00ffc300
current_column                  equ $00ffc2f0
target_row                      equ $00ffc302
current_row                     equ $00ffc2f2
view_moving                     equ $00ffc2fc
view_active                     equ $00ffc2fe
advance_view_centering          equ $00ff5cb6
end_record_task                 equ $00ff3108

process_scene_view_centering_task_com23:
        clr.b   view_moving.l
        clr.l   $16(a0)
        move.w  target_column.l,d0
        sub.w   current_column.l,d0
        beq.b   .center_row
        bpl.b   .column_positive
        neg.w   d0
        move.l  #$fffe0000,$12(a0)
        bra.b   .move_column
.column_positive:
        move.l  #$20000,$12(a0)
.move_column:
        bsr.w   advance_view_centering
.center_row:
        clr.b   view_moving.l
        clr.l   $12(a0)
        move.w  target_row.l,d0
        sub.w   current_row.l,d0
        beq.b   .finish
        bpl.b   .row_positive
        neg.w   d0
        move.l  #$fffe0000,$16(a0)
        bra.b   .move_row
.row_positive:
        move.l  #$20000,$16(a0)
.move_row:
        bsr.w   advance_view_centering
.finish:
        clr.w   view_active.l
        bra.w   end_record_task
