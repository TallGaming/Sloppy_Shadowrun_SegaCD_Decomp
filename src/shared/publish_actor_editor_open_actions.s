; Send the open actions command from the actor attribute editor.
; COM_10.P +$769E

        org     $00ff769e

editor_command             equ     $00000038
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_open_actions:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
