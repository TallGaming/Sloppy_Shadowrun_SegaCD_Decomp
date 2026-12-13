; Send the open details command from the actor attribute editor.
; COM_10.P +$7706

        org     $00ff7706

editor_command             equ     $0000004a
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_open_details:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
