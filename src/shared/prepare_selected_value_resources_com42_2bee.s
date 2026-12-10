; Register two selected-value resources in six game overlays.
; The second descriptor matches the maintained selected-value data. The
; mapped resource helper reads both pointers as data. Bounds are unproven.

        org     $00ff2bee

first_value_descriptor        equ     $00ff2eec
selected_value_descriptor     equ     $00ff2f0c
register_value_descriptor     equ     $00ff4152

prepare_selected_value_resources_com42_2bee:
        ; Register the two data descriptors in slots two and three.
        lea.l   first_value_descriptor.l,a2
        move.b  #$2,d0
        bsr.w   register_value_descriptor
        lea.l   selected_value_descriptor.l,a2
        move.b  #$3,d0
        bra.w   register_value_descriptor

prepare_selected_value_resources_com42_2bee_end:
        ifne    prepare_selected_value_resources_com42_2bee_end-$00ff2c0a
        fail    "prepare_selected_value_resources_com42_2bee size changed"
        endif
