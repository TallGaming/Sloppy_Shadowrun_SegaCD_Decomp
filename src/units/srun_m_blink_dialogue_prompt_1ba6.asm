; SRUN_M.PRG +$1BA6 | 1 mapped registration(s).
; The dialogue task owns the active byte at +$2D.
; Toggle bit 7 every eight ticks until the parent clears the byte.

        org     $00ff1ba6

finish_task              equ     $00ff52f2

blink_dialogue_prompt:
        movea.l $30(a0),a1
        tst.b   $2d(a1)
        beq.w   finish_task
        subq.b  #$1,$22(a0)
        bne.b   keep_prompt
        move.b  #$8,$22(a0)
        eori.b  #$80,$6(a0)

keep_prompt:
        rts
