; Send the open values command from the actor attribute editor.
; COM_10.P +$76E6

        org     $00ff76e6

editor_command             equ     $00000046
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_open_values:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
