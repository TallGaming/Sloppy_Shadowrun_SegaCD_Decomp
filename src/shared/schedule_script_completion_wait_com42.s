; COM_42.P +$1F04 | 6 mapped copies.
; The script table entry rewinds one word. The second entry registers
; the completion task directly. Set both wait bytes only on success.

        org     $00ff1f04

wait_completion          equ     $00ff1f2a
create_task              equ     $00ff3608
script_cursor            equ     $00ffba0c
script_wait              equ     $00ffba14
script_latch             equ     $00ffba15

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
