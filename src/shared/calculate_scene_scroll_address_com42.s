; Calculate the COM_42 scene-scroll address.
; COM_42.P [0x472C,0x473E); 18 bytes in 6 game images.
; Combine the caller-provided scroll coordinates with the $E000 base
; and publish the address. Matched scene-row and scene-column refresh
; routines call this helper.

        org     $00ff472c

scene_scroll_address           equ     $00ffc408

calculate_scene_scroll_address_com42:
        ; Calculate and publish the scene-scroll address.
        lsl.w     #$1,d0
        lsl.w     #$7,d1
        add.w     d1,d0
        addi.w    #$e000,d0
        move.w    d0,scene_scroll_address.l
        rts

calculate_scene_scroll_address_com42_end:
        ifne    calculate_scene_scroll_address_com42_end-calculate_scene_scroll_address_com42-$12
        fail    "calculate_scene_scroll_address_com42 size changed"
        endif
