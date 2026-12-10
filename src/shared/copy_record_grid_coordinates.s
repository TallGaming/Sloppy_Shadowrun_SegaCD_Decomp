; Copy the current grid coordinates to a record.
; COM_10.P [0xA326,0xA338); 18 bytes in 31 game images.
; Copy the current horizontal and vertical grid bytes into record
; offsets +$42 and +$43. Matched record movement routines use these
; coordinate fields.

        org     $00ffa326

grid_column                    equ     $0021ab9f
grid_row                       equ     $0021aba1

copy_record_grid_coordinates:
        ; Publish the current coordinates in the record.
        move.b    grid_column.l,$42(a1)
        move.b    grid_row.l,$43(a1)
        rts

copy_record_grid_coordinates_end:
        ifne    copy_record_grid_coordinates_end-copy_record_grid_coordinates-$12
        fail    "copy_record_grid_coordinates size changed"
        endif
