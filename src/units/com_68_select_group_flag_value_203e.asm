; Compare a scene byte and select one of two packed values for the group flag.
; COM_68.P +$203E. Opcode $4D uses the pointer at +$1752.

        org     $00ff203e

script_cursor              equ     $00ffc40c
apply_group_flag           equ     $00ff1ec4

com_68_select_group_flag_value_203e:
        movea.l   script_cursor.l,a0
        andi.l    #$ffff,d0
        addi.l    #$ffbd36,d0
        movea.l   d0,a1
        move.w    (a0)+,d2
        move.w    (a0)+,d0
        move.w    (a0)+,d1
        move.l    a0,script_cursor.l
        cmp.b     (a1),d2
        beq.b     use_high_byte
        andi.w    #$ff,d1
        or.w      d1,d0
        bra.w     apply_group_flag

use_high_byte:
        lsr.w     #$8,d1
        or.w      d1,d0
        bra.w     apply_group_flag
