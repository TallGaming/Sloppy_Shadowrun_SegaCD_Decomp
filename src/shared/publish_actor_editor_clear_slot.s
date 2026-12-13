; Send the clear slot command from the actor attribute editor.
; COM_10.P +$76DE

        org     $00ff76de

editor_command             equ     $0000005c
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_clear_slot:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
