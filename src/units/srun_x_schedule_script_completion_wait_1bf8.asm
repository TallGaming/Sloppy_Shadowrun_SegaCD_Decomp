; SRUN_X.P +$1BF8 | 1 mapped copy.
; Slot 25 of the table at $FF16C2 backs up the script cursor.
; The branch at +$1C5C enters after that step. Set both wait flags
; only when the completion callback is registered.

        org     $00ff1bf8

wait_completion          equ     $00ff1c1e
create_task              equ     $00ff2396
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
