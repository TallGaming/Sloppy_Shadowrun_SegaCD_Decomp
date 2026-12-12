; COM_42.P +$802E | 3 mapped registration(s).
; Install the window continuation and submit four requests.
; Clear the record index before releasing the task.

        org     $00ff802e

finish_task              equ     $00ff36ac
wait_tick                equ     $00ff36ee
submit_window            equ     $00ff39ee
update_window            equ     $00ff8084
window_callback          equ     $00ff80ae
alternate_record         equ     $00ff812e
record_flags             equ     $00ffb9eb
script_wait              equ     $00ffba14
record_index             equ     $00ffba9c
record_mode              equ     $00ffc6ea

run_script_window_phase:
        tst.b   record_mode.l
        beq.b   start_window
        bra.w   alternate_record

start_window:
        move.b  #$ff,script_wait.l
        move.l  #window_callback,$34(a0)
        move.w  #$4,$26(a0)
        bsr.w   wait_tick
        bsr.w   update_window
        move.w  #$d120,d0
        move.w  #$310,d1
        bsr.w   submit_window
        subq.w  #$1,$26(a0)
        bsr.w   wait_tick
        clr.b   script_wait.l
        andi.b  #$fc,record_flags.l
        clr.w   record_index.l
        bra.w   finish_task
