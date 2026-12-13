; Use the high operand byte on equality and the low byte otherwise.
; COM_23.P +$249E

        org     $00ff249e

script_cursor           equ     $ffb90c
state_bytes             equ     $ffb234
apply_flag              equ     $ff2322

select_flag_operand_com23:
        movea.l script_cursor.l,a0
        andi.l  #$ffff,d0
        addi.l  #state_bytes,d0
        movea.l d0,a1
        move.w  (a0)+,d2
        move.w  (a0)+,d0
        move.w  (a0)+,d1
        move.l  a0,script_cursor.l
        cmp.b   (a1),d2
        beq.b   .equal
        andi.w  #$ff,d1
        or.w    d1,d0
        bra.w   apply_flag
.equal:
        lsr.w   #8,d1
        or.w    d1,d0
        bra.w   apply_flag
