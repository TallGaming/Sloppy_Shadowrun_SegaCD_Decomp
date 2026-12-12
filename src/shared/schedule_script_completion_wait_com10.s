; COM_10.P +$1C6A | 30 mapped copies.
; The command table entry backs up the cursor by one word.
; The branch entry skips that step. Block the script only on success.

        org     $00ff1c6a

wait_completion          equ     $00ff1c88
create_task              equ     $00ff3be8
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
