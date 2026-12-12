; COM_53.P +$802E | 3 mapped registration(s).
; Hold the script while the record phase advances in $400 steps.
; Clear the low two flags and the record index at wrap.

        org     $00ff802e

finish_task              equ     $00ff36ac
wait_tick                equ     $00ff36ee
update_record            equ     $00ff806c
record_flags             equ     $00ffb9eb
script_wait              equ     $00ffba14
record_index             equ     $00ffba9c
record_mode              equ     $00ffc6ea

run_script_record_phase:
        tst.b   record_mode.l
        beq.b   start_phase
        bra.w   update_record

start_phase:
        move.b  #$ff,script_wait.l
        bsr.w   wait_tick
        bsr.w   update_record
        addi.w  #$400,$3a(a0)
        beq.b   release_script
        rts

release_script:
        clr.b   script_wait.l
        andi.b  #$fc,record_flags.l
        clr.w   record_index.l
        bra.w   finish_task
