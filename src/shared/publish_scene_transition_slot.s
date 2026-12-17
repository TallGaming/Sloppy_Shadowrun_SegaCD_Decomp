; Publish the scene value and dialogue slot before the transition starts.
; The same instructions serve the standard overlays and COM_50.P.

        org     $00ff7d46

scene_value         equ $00ffcf96
dialogue_slot       equ $00ffcf98
published_scene     equ $00ffc3a0
published_slot      equ $00ffc3ce
scene_flags         equ $00ffc353

publish_scene_transition_slot:
        move.w  scene_value.l,d0
        move.w  d0,published_scene.l
        move.w  dialogue_slot.l,d0
        move.w  d0,published_slot.l
        bset    #2,scene_flags.l
        rts
