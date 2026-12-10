; Prepare the selected-value display resource.
; COM_10.P [0x649A,0x64A8); 14 bytes in 30 game images.
; Register the existing selected-value descriptor in slot three. The
; matched selected-value display setup calls this routine.

        org     $00ff649a

selected_value_descriptor      equ     $00ff6764
register_display_descriptor    equ     $00ff3474

prepare_selected_value_resource:
        ; Register the selected-value descriptor.
        lea.l     selected_value_descriptor.l,a2
        move.b    #$3,d0
        bra.w     register_display_descriptor

prepare_selected_value_resource_end:
        ifne    prepare_selected_value_resource_end-prepare_selected_value_resource-$e
        fail    "prepare_selected_value_resource size changed"
        endif
