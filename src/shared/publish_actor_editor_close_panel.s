; Send the close panel command from the actor attribute editor.
; COM_10.P +$76FE

        org     $00ff76fe

editor_command             equ     $00000049
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_close_panel:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
