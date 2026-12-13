; Replace the script cursor only when the state word matches the argument.
; COM_23.P +$2AAE. Opcode $49 uses the pointer at +$197C.

        org     $00ff2aae

script_cursor              equ     $00ffb90c

branch_script_word_equal_com23:
        movea.l   script_cursor.l,a0
        movea.l   (a0)+,a1
        movea.l   (a0)+,a2
        move.l    a0,script_cursor.l
        cmp.w     (a1),d0
        beq.b     take_branch
        rts

take_branch:
        move.l    a2,script_cursor.l
        rts
