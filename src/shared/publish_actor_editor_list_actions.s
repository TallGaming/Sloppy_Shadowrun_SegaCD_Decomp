; Send the list actions command from the actor attribute editor.
; COM_10.P +$7546

        org     $00ff7546

editor_command             equ     $0000003e
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_list_actions:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
