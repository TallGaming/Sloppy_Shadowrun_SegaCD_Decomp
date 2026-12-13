; Send the close actions command from the actor attribute editor.
; COM_10.P +$76A6

        org     $00ff76a6

editor_command             equ     $00000039
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_close_actions:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
