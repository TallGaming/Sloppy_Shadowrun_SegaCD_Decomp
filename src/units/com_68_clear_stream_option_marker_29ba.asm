 ; Publish the alternate stream-panel option marker in COM_68.
 ; COM_68.P [0x29BA,0x29CC). The panel-input task supplies the fields.

        org     $00ff29ba

publish_panel_mode      equ $00ff31e8

com_68_clear_stream_option_marker_29ba:
        move.w  $40(a0),d0
        lsl.w   #4,d0
        or.w    $44(a0),d0
        ori.w   #$9200,d0
        bra.w   publish_panel_mode
