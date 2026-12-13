; Test a scene byte and combine the matching script operand with the flag selector.
; SRUN_M.PRG +$26DC

        org     $00ff26dc

script_cursor           equ     $ffc40c
scene_bytes             equ     $ffbd36
apply_flag              equ     $ff2570

select_scene_flag_operand:
        movea.l script_cursor.l,a0
        andi.l  #$ffff,d0
        addi.l  #scene_bytes,d0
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
