; Select and dispatch a scene display descriptor.
; COM_10.P [0x2CC0,0x2CD2); 18 bytes in 31 overlays.
; The matched scene descriptor loader calls this entry three times.
; The low byte of D1 indexes 32-byte descriptors at $FFCE8E; A2 receives
; the selected descriptor. Tail-call the existing display helper.
; Descriptor bounds and helper effects are not established.

        org     $00ff2cc0

display_descriptor_table       equ     $00ffce8e
dispatch_display_descriptor    equ     $00ff3474

dispatch_scene_display_descriptor:
        ; Select the descriptor indexed by D1 and dispatch it.
        movea.l   display_descriptor_table.l,a2
        andi.w    #$ff,d1
        lsl.w     #$5,d1
        adda.w    d1,a2
        bra.w     dispatch_display_descriptor

dispatch_scene_display_descriptor_end:
        ifne    dispatch_scene_display_descriptor_end-dispatch_scene_display_descriptor-$12
        fail    "dispatch_scene_display_descriptor size changed"
        endif
