; Send the show one choice command from the actor attribute editor.
; COM_10.P +$76B6

        org     $00ff76b6

editor_command             equ     $0000005d
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_show_one_choice:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
