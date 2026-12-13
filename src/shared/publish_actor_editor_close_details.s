; Send the close details command from the actor attribute editor.
; COM_10.P +$770E

        org     $00ff770e

editor_command             equ     $0000004b
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_close_details:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
