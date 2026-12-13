; Read the script offset and form the scene address in A2 relative to $42000.
; COM_42.P +$1EE4. Opcode $1B uses the pointer at +$18F0.

        org     $00ff1ee4

script_cursor              equ     $00ffba0c
return_to_script           equ     $00ff8172

read_script_offset_42000_com42:
        movea.l   script_cursor.l,a0
        move.w    (a0)+,d1
        andi.l    #$ffff,d1
        addi.l    #$42000,d1
        movea.l   d1,a2
        move.l    a0,script_cursor.l
        bra.w     return_to_script
