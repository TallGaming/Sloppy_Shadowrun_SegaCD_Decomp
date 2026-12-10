; Draw the two segments of a record-status bar.
; COM_10.P [0x6FB6,0x6FD8); 34 bytes in 40 game images.
; For nonnegative D4 and D3, write D2 and D1 respectively to the VDP
; data port for the original DBRA counts. Matched record-attribute and
; record-status bar routines call this helper.

        org     $00ff6fb6

vdp_data_port                  equ     $00c00000

draw_record_status_bar_segments:
        ; Draw the first segment when its count is nonnegative.
        tst.w     d4
        bmi.b     draw_record_status_bar_segments_second_segment
        move.w    d4,d6
draw_record_status_bar_segments_first_tile:
        move.w    d2,vdp_data_port.l
        dbra      d6,draw_record_status_bar_segments_first_tile
draw_record_status_bar_segments_second_segment:
        ; Draw the second segment when its count is nonnegative.
        tst.w     d3
        bmi.b     draw_record_status_bar_segments_done
        move.w    d3,d6
draw_record_status_bar_segments_second_tile:
        move.w    d1,vdp_data_port.l
        dbra      d6,draw_record_status_bar_segments_second_tile
draw_record_status_bar_segments_done:
        rts

draw_record_status_bar_segments_end:
        ifne    draw_record_status_bar_segments_end-draw_record_status_bar_segments-$22
        fail    "draw_record_status_bar_segments size changed"
        endif
