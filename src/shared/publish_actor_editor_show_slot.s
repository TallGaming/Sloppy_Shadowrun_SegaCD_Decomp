; Send the show slot command from the actor attribute editor.
; COM_10.P +$76D6

        org     $00ff76d6

editor_command             equ     $0000005b
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_show_slot:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
