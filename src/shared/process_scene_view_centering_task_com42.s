; Center the scene view on both coordinates in COM_42-style overlays.
; COM_42.P [0x60BA,0x6128); 110 bytes in six overlays.
; The matched setup starts this task. The movement helper remains separate.

        org     $00ff60ba

target_column                   equ $00ffc400
current_column                  equ $00ffc3f0
target_row                      equ $00ffc402
current_row                     equ $00ffc3f2
view_moving                     equ $00ffc3fc
view_active                     equ $00ffc3fe
advance_view_centering          equ $00ff6128
end_record_task                 equ $00ff36ac

process_scene_view_centering_task_com42:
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
