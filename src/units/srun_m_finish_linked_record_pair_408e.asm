; SRUN_M.PRG +$408E | 1 mapped registration(s).
; Both children keep the linked record address at +$30.
; Retire this child when the linked byte at +$2C becomes nonzero.

        org     $00ff408e

finish_task              equ     $00ff52f2

finish_linked_record_pair:
        movea.l $30(a0),a1
        tst.b   $2c(a1)
        bne.w   finish_task
        rts
