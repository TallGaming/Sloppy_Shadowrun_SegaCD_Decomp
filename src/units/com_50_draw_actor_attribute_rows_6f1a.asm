; The record editor selects additional attribute rows from actor field $44.
; COM_50.P +$6F1A

        org     $00ff6f1a

selected_actor          equ     $21abd4
points_left             equ     $ffcf87
first_value             equ     $ffcf8a
second_value            equ     $ffcf8b
third_value             equ     $ffcf8c
draw_bars               equ     $ff6f42
draw_value              equ     $ff6fbe
point_labels            equ     $ff77a6
draw_points             equ     $ff7254

com_50_draw_actor_attribute_rows_6f1a:
        movea.l selected_actor.l,a1
        bsr.w   draw_bars
        cmpi.b  #2,$44(a1)
        beq.w   .third
        cmpi.b  #5,$44(a1)
        beq.b   .third
        cmpi.b  #3,$44(a1)
        beq.w   .pair
        rts

; Preserve the separate 54-byte bar routine called above.
        ds.b    54
.third:
        clr.w   d4
        move.b  third_value.l,d4
        move.w  #$c89e,d5
        bsr.w   draw_value
.pair:
        clr.w   d4
        move.b  first_value.l,d4
        move.w  #$c69e,d5
        bsr.w   draw_value
        clr.w   d4
        move.b  second_value.l,d4
        move.w  #$c79e,d5
        bsr.w   draw_value

; Finish with the points available for these attributes.
        clr.l   d0
        move.b  points_left.l,d0
        move.w  #$c5b2,d5
        lea     point_labels.l,a3
        bra.w   draw_points
