; Send the close menu command from the actor attribute editor.
; COM_10.P +$7696

        org     $00ff7696

editor_command             equ     $0000002f
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_close_menu:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
