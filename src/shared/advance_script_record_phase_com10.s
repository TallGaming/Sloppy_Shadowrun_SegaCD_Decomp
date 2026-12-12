; COM_10.P +$7FD8 | 30 mapped registration(s).
; Advance the phase by $800 per tick. On wrap, apply the script pair.
; Release the script wait flag when the input check clears carry.

        org     $00ff7fd8

apply_pair               equ     $00ff32c6
check_input              equ     $00ff34ca
finish_task              equ     $00ff3ca8
wait_tick                equ     $00ff3cea
update_record            equ     $00ff802a
record_flags             equ     $00ffc3eb
script_wait              equ     $00ffc414
record_index             equ     $00ffc49c
script_data              equ     $00ffce8e

advance_script_record_phase:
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
