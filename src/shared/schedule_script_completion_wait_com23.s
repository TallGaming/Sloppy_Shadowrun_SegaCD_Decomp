; COM_23.P +$1F78 | 2 mapped copies.
; The script table entry rewinds one word. The second entry registers
; the completion task directly. Set both wait bytes only on success.

        org     $00ff1f78

wait_completion          equ     $00ff1f9e
create_task              equ     $00ff3064
script_cursor            equ     $00ffb90c
script_wait              equ     $00ffb914
script_latch             equ     $00ffb915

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
