 ; Publish the selected stream-panel option marker in COM_68.
 ; COM_68.P [0x29A8,0x29BA). The panel task supplies the fields.

        org     $00ff29a8

publish_panel_mode      equ $00ff31e8

com_68_show_stream_option_marker_29a8:
        move.w  $40(a0),d0
        lsl.w   #4,d0
        or.w    $44(a0),d0
        ori.w   #$9100,d0
        bra.w   publish_panel_mode
