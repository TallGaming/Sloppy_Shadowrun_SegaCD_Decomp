; Send the close summary command from the actor attribute editor.
; COM_10.P +$76CE

        org     $00ff76ce

editor_command             equ     $00000043
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_close_summary:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
