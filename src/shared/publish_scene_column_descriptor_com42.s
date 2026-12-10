; Publish a scene-grid column descriptor for COM_42.
; COM_42.P [0x4AC0,0x4B3A); 122 bytes in 6 game images.
; Prepare scene-grid region coordinates and publish the descriptor for
; the scene-cell buffer. Matched scene-scroll routines call this path.
; The actual transfer remains outside this source.

        org     $00ff4ac0

scene_scroll_address           equ     $00ffc408
scene_transfer_mode            equ     $00ffc40a
scene_transfer_buffer          equ     $00ffc40c
scene_transfer_address         equ     $00ffc410
scene_region_first             equ     $00ffc412
scene_region_second            equ     $00ffc414
scene_region_third             equ     $00ffc416
scene_region_fourth            equ     $00ffc418
scroll_state_y                 equ     $00ffc41e
published_scroll_x             equ     $00ffc420
scene_cell_buffer              equ     $0023e700

publish_scene_column_descriptor_com42:
        ; Prepare the scene column descriptor.
        move.l    #scene_cell_buffer,scene_transfer_buffer.l
        move.w    scene_scroll_address.l,scene_transfer_address.l
        move.w    #$20,d2
        sub.w     scroll_state_y.l,d2
        cmpi.w    #$1e,d2
        bcc.b     publish_scene_column_descriptor_com42_first_region_split
        move.w    #$1e,d3
        sub.w     d2,d3
        bra.w     publish_scene_column_descriptor_com42_first_region_ready
publish_scene_column_descriptor_com42_first_region_split:
        move.w    #$1e,d2
        clr.w     d3
publish_scene_column_descriptor_com42_first_region_ready:
        move.w    d2,scene_region_first.l
        move.w    d3,scene_region_second.l
        move.w    #$40,d2
        sub.w     published_scroll_x.l,d2
        cmpi.w    #$2,d2
        bcc.b     publish_scene_column_descriptor_com42_second_region_split
        move.w    #$2,d3
        sub.w     d2,d3
        bra.w     publish_scene_column_descriptor_com42_second_region_ready
publish_scene_column_descriptor_com42_second_region_split:
        ; Prepare the second region.
        move.w    #$2,d2
        clr.w     d3
publish_scene_column_descriptor_com42_second_region_ready:
        move.w    d2,scene_region_third.l
        move.w    d3,scene_region_fourth.l
        ori.b     #$1,scene_transfer_mode.l
        andi.w    #$fffe,sr
        rts

publish_scene_column_descriptor_com42_end:
        ifne    publish_scene_column_descriptor_com42_end-publish_scene_column_descriptor_com42-$7a
        fail    "publish_scene_column_descriptor_com42 size changed"
        endif
