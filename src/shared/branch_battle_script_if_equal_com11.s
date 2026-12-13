; BTL_11.D at $21012E uses $36 to loop to $21012C while $FFCE70 is zero.
; COM_11.P +$24B8

        org     $00ff24b8

battle_cursor           equ     $00ffc40c

branch_battle_script_if_equal_com11:
        movea.l battle_cursor.l,a0
        movea.l (a0)+,a1               ; Word to test.
        movea.l (a0)+,a2               ; Script destination on equality.
        move.l  a0,battle_cursor.l
        cmp.w   (a1),d0
        beq.b   take_branch
        rts
take_branch:
        move.l  a2,battle_cursor.l
        rts
