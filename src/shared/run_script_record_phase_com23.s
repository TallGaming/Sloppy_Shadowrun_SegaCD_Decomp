; COM_23.P +$7C18 | 2 mapped registration(s).
; Use the alternate record path when the mode flag is set.
; The normal path holds script execution until the phase and input tests finish.

        org     $00ff7c18

finish_task              equ     $00ff3108
wait_tick                equ     $00ff314a
apply_pair               equ     $00ff39ea
check_input              equ     $00ff3c06
update_record            equ     $00ff7c7e
record_flags             equ     $00ffb8eb
script_wait              equ     $00ffb914
record_index             equ     $00ffb99c
script_data              equ     $00ffc5cc
record_mode              equ     $00ffc5ea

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
