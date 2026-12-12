; COM_68.P +$A2AE | 1 mapped copy.
; The two linked record initializers take the low byte of each grid word.
; Set the child coordinates at +$41 and +$42.

        org     $00ffa2ae

grid_x                   equ     $0021ab9f
grid_y                   equ     $0021aba1

copy_linked_record_grid_position:
        move.b  grid_x.l,$41(a1)
        move.b  grid_y.l,$42(a1)
        rts
