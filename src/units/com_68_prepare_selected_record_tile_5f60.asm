; COM_68.P +$5F60 | 1 mapped copy.
; The value sequence supplies the selected record for the grid tile path.
; Enter the helper after its default argument setup.

        org     $00ff5f60

selected_record          equ     $0021abda
tile_value               equ     $0021ac34
prepare_grid_tile        equ     $00ff5f84

prepare_selected_record_tile:
        move.w  #$5000,d5
        movea.l selected_record.l,a1
        lea.l   tile_value.l,a3
        bra.w   prepare_grid_tile
