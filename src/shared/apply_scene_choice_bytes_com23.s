; Scene choice 6 copies the choice bytes into the selected record.
; COM_23.P +$48B4

        org     $00ff48b4

selected_record            equ     $00ffc3b4
begin_record_change        equ     $00ff5ee6
choice_byte_a              equ     $00ffc3ce
choice_byte_b              equ     $00ffc3cf
refresh_record_grid        equ     $00ff5f2c
end_record_change          equ     $00ff5ef0
update_record              equ     $00ff47b6

apply_scene_choice_bytes_com23:
        movem.l   a0,-(a7)
        movea.l   selected_record.l,a0
        bsr.w     begin_record_change
        move.b    choice_byte_a.l,$75(a0)
        move.b    choice_byte_b.l,$76(a0)
        bsr.w     refresh_record_grid
        bsr.w     end_record_change
        movem.l   (a7)+,a0
        bra.w     update_record
