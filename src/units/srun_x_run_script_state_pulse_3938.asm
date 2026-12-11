 ; Run a script-state callback that alternates a display slot word.
 ; SRUN_X.P [0x3938,0x39AA). The matched script-state gate
 ; installs this callback. Matched slot code uses the same buffer and marker.

        org     $00ff3938

display_slot_word             equ $00ffc8b0
display_slot_marker           equ $00ffc8a8
input_active            equ $00ffc414
publish_state_event     equ $00ff4348
wait_record_task        equ $00ff2498
copy_and_mark_slot     equ $00ff2f2e
finish_script_task      equ $00ff2456

srun_x_run_script_state_pulse_3938:
        ; Set the first slot word and publish its event.
        move.w  #8,display_slot_word.l
        move.w  #$ffff,display_slot_marker.l
        move.b  #$34,d0
        bsr.w   publish_state_event
        bsr.w   wait_record_task
        bsr.w   wait_record_task
        ; Clear the slot word, then set it for the second update.
        move.w  #0,display_slot_word.l
        move.w  #$ffff,display_slot_marker.l
        bsr.w   wait_record_task
        bsr.w   wait_record_task
        move.w  #8,display_slot_word.l
        move.w  #$ffff,display_slot_marker.l
        bsr.w   copy_and_mark_slot
        bsr.w   wait_record_task
        bsr.w   wait_record_task
        move.w  #0,display_slot_word.l
        move.w  #$ffff,display_slot_marker.l
        bsr.w   wait_record_task
        clr.b   input_active.l
        bra.w   finish_script_task
