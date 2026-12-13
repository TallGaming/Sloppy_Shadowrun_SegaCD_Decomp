; Send the clear choice command from the actor attribute editor.
; COM_10.P +$76BE

        org     $00ff76be

editor_command             equ     $0000005a
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_clear_choice:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
