; Add the selected option to the editor base through the shared mode routine.
; COM_10.P +$7052

        org     $00ff7052

add_selected_choice        equ     $00ff705c

show_editor_selection_com10:
        move.w    #$4e,d0
        bra.b     add_selected_choice
