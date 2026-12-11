 ; Publish the alternate marker for the selected stream-panel option.
 ; COM_10.P [0x295E,0x2970); identical in 31 overlays.
 ; The matched panel-input task supplies the record fields.

        org     $00ff295e

publish_panel_mode      equ $00ff2f94

clear_stream_option_marker_com10:
        move.w  $40(a0),d0
        lsl.w   #4,d0
        or.w    $44(a0),d0
        ori.w   #$9200,d0
        bra.w   publish_panel_mode
