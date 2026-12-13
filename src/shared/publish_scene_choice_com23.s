; Publish the scene choice and mark its status with the all-ones word.
; COM_23.P +$24D4. Opcode $69 uses the pointer at +$19FC.

        org     $00ff24d4

choice_value               equ     $00ffc640
choice_status              equ     $00ffc63e

publish_scene_choice_com23:
        move.w    d0,choice_value.l
        move.w    #$ffff,choice_status.l
        rts
