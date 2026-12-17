; Read the current state word for the scene slot lookup.
; Fall through to the matched high-byte lookup.
; The next instruction belongs to the separately matched routine.

        org     $00ff1324

scene_state_word           equ     $00ffcf96

lookup_active_scene_slot:
        move.w   scene_state_word.l,d1
