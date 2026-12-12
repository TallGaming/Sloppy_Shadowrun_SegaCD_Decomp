; COM_68.P +$81D2 | 1 mapped registration(s).
; Use the alternate record path when the mode flag is set.
; The normal path holds script execution until the phase and input tests finish.

        org     $00ff81d2

apply_pair               equ     $00ff34f8
check_input              equ     $00ff36fc
finish_task              equ     $00ff3edc
wait_tick                equ     $00ff3f1e
update_record            equ     $00ff8238
record_flags             equ     $00ffc3eb
script_wait              equ     $00ffc414
record_index             equ     $00ffc49c
script_data              equ     $00ffce8e
record_mode              equ     $00ffceb0

run_script_record_phase:
        tst.b   record_mode.l
        beq.b   start_phase
        bra.w   update_record

start_phase:
        move.b  #$ff,script_wait.l
        bsr.w   wait_tick
        bsr.w   update_record
        addi.w  #$800,$3a(a0)
        beq.b   phase_wrapped
        rts

phase_wrapped:
        subi.w  #$800,$3a(a0)
        movea.l script_data.l,a2
        move.b  #$3,d0
        move.b  #$4,d1
        bsr.w   apply_pair
        bsr.w   wait_tick
        bsr.w   update_record
        bsr.w   check_input
        bcc.b   release_script
        rts

release_script:
        clr.b   script_wait.l
        andi.b  #$fc,record_flags.l
        clr.w   record_index.l
        bra.w   finish_task
