; SRUN_A.P +$A512 | 1 mapped copy.
; Read the current script state before building the active entries.
; Finish the state update through the second local helper.

        org     $00ffa512

build_active_entries     equ     $00ffa522
update_entries           equ     $00ffa69e
script_state             equ     $00ffcdb8

build_script_record_assets:
        move.w  script_state.l,d2
        bsr.w   build_active_entries
        bsr.w   update_entries
        rts
