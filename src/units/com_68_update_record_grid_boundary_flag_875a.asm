; Shadowrun Sega CD -- COM_68.P Update a record boundary flag from its grid position and movement.
;
; Canonical [0x875A,0x87D2), 120 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x8672 enter this routine.
; A0 points to a record. Words +$12 and +$16 select horizontal and
; vertical movement. Bytes +$41/+$42 hold the grid position, and
; byte +$2C receives the result of the boundary comparison.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff875a

grid_origin_x_byte             equ     $0021ab9f
grid_origin_y_byte             equ     $0021aba1

com_68_update_record_grid_boundary_flag_875a:
        ; Update a record boundary flag from its grid position and movement.
        clr.b     $2c(a0)
        tst.w     $12(a0)
        bne.b     .check_horizontal_direction
        tst.w     $16(a0)
        bne.b     .check_vertical_direction
        rts
.check_vertical_direction:
        bpl.b     .positive_vertical
        move.b    #$7,d0
        add.b     grid_origin_y_byte.l,d0
        cmp.b     $42(a0),d0
        bcs.w     .finish_boundary_check
        move.b    #$1,$2c(a0)
        bra.b     .finish_boundary_check
.positive_vertical:
        move.b    #$7,d0
        add.b     grid_origin_y_byte.l,d0
        cmp.b     $42(a0),d0
        bhi.b     .finish_boundary_check
        move.b    #$1,$2c(a0)
        bra.b     .finish_boundary_check
.check_horizontal_direction:
        bpl.b     .positive_horizontal
        move.b    #$a,d0
        add.b     grid_origin_x_byte.l,d0
        cmp.b     $41(a0),d0
        bcs.b     .finish_boundary_check
        move.b    #$1,$2c(a0)
        bra.b     .finish_boundary_check
.positive_horizontal:
        move.b    #$a,d0
        add.b     grid_origin_x_byte.l,d0
        cmp.b     $41(a0),d0
        bhi.b     .finish_boundary_check
        move.b    #$1,$2c(a0)
.finish_boundary_check:
        rts

com_68_update_record_grid_boundary_flag_875a_end:
        ifne    com_68_update_record_grid_boundary_flag_875a_end-$00ff87d2
        fail    "com_68_update_record_grid_boundary_flag_875a size changed"
        endif
