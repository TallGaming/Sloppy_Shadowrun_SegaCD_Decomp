; Back up the cursor and request an idle input check before resuming.
; COM_10.P +$189E

        org     $00ff189e

script_cursor           equ     $ffc40c
input_task              equ     $ff18c6
register_task           equ     $ff3be8
script_wait             equ     $ffc414
input_state             equ     $ffce74

start_idle_input_wait:
        subq.l  #2,script_cursor.l
        lea     input_task.l,a1
        bsr.w   register_task
        bcc.w   .wait
        rts
.wait:

        move.w  #$ffff,script_wait.l
        move.w  #1,input_state.l
        rts
