; Send the open summary command from the actor attribute editor.
; COM_10.P +$76C6

        org     $00ff76c6

editor_command             equ     $00000042
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_open_summary:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
