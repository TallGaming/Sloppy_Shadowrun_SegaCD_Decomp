; Send the list categories command from the actor attribute editor.
; COM_10.P +$754E

        org     $00ff754e

editor_command             equ     $0000003f
publish_selection_mode     equ     $00ff2f94

publish_actor_editor_list_categories:
        move.w    #editor_command,d0
        bra.w     publish_selection_mode
