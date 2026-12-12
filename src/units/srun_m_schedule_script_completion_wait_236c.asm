; SRUN_M.PRG +$236C | 1 mapped copy.
; Rewind the cursor by one word for the script table entry.
; The second entry skips the rewind. Set the wait state only on success.

        org     $00ff236c

wait_completion          equ     $00ff238a
create_task              equ     $00ff5232
script_cursor            equ     $00ffc40c
script_wait              equ     $00ffc414

schedule_script_completion_wait:
        subq.l  #$2,script_cursor.l

register_wait:
        lea.l   wait_completion.l,a1
        bsr.w   create_task
        bcc.b   block_script
        rts

block_script:
        move.w  #$ffff,script_wait.l
        rts
