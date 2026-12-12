; COM_42.P +$71D0 | 6 mapped copies.
; The linked scene task selects slot three before the child runs.
; Pass its local resource address to the existing slot helper.

        org     $00ff71d0

copy_slot                equ     $00ff4152
scene_resource           equ     $00ff7efc

prepare_linked_scene_slot:
        lea.l   scene_resource.l,a2
        move.b  #$3,d0
        bra.w   copy_slot
