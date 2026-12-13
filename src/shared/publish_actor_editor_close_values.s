; Send the close values command from the actor attribute editor.
; COM_10.P +$76EE

        org     $00ff76ee

editor_command             equ     $00000047
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_close_values:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
