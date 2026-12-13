; Send the list slots command from the actor attribute editor.
; COM_10.P +$7556

        org     $00ff7556

editor_command             equ     $00000044
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_list_slots:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
