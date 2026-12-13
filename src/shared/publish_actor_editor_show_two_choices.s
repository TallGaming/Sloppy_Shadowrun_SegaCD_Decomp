; Send the show two choices command from the actor attribute editor.
; COM_10.P +$76AE

        org     $00ff76ae

editor_command             equ     $00000059
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_show_two_choices:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
