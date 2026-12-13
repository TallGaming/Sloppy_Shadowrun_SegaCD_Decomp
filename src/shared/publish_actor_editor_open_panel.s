; Send the open panel command from the actor attribute editor.
; COM_10.P +$76F6

        org     $00ff76f6

editor_command             equ     $00000048
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_open_panel:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
