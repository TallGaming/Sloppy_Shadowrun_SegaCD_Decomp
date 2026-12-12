; COM_68.P +$1CB8 | 1 mapped copy.
; Rewind the cursor by one word for the script table entry.
; The second entry skips the rewind. Set the wait state only on success.

        org     $00ff1cb8

wait_completion          equ     $00ff1cde
create_task              equ     $00ff3e1c
script_cursor            equ     $00ffc40c
script_wait              equ     $00ffc414
script_latch             equ     $00ffc415

schedule_script_completion_wait:
        subq.l  #$2,script_cursor.l

register_wait:
        lea.l   wait_completion.l,a1
        bsr.w   create_task
        bcc.b   block_script
        rts

block_script:
        move.b  #$ff,script_latch.l
        move.b  #$ff,script_wait.l
        rts
