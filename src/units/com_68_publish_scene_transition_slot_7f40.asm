; Publish the two scene fields before starting the indexed transition.
; COM_68.P +$7F40

        org     $00ff7f40

scene_value                equ     $00ffcf98
published_scene            equ     $00ffc3a0
dialogue_slot              equ     $00ffcf9a
published_slot             equ     $00ffc3ce
scene_flags                equ     $00ffc353

com_68_publish_scene_transition_slot_7f40:
        move.w    scene_value.l,d0
        move.w    d0,published_scene.l
        move.w    dialogue_slot.l,d0
        move.w    d0,published_slot.l
        ; Signal the request after writing its parameters.
        bset.b    #$2,scene_flags.l
        rts
