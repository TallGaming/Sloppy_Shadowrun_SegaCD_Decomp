; Build a selected-record option list for COM_23.
; COM_23.P [0x6374,0x6416); 162 bytes in 2 game images.
; Scan 14 bytes beginning at selected-record offset +$5E. Build the
; option buffer and call the existing frame and record-value helpers.
; Report the original carry result. Record and display bounds are unproven.

        org     $00ff6374

display_column                 equ     $00ffb85c
display_row                    equ     $00ffb85e
saved_column                   equ     $00ffc28e
saved_row                      equ     $00ffc290
display_buffer                 equ     $00204400
selected_record                equ     $00ffc3b4
option_buffer                  equ     $00ffc32e
option_state_a                 equ     $00ffc2a4
option_state_b                 equ     $00ffc2a6
option_state_c                 equ     $00ffc2a7
option_display_code            equ     $00ffc2a8
selected_option                equ     $00ffc610
preserved_frame_transfer       equ     $00ff344c
lookup_record_option           equ     $00ff6482

build_record_option_list_com23:
        ; Prepare the selected record and display buffers.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        lea.l     display_buffer.l,a1
        move.w    #$9800,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        movea.l   selected_record.l,a2
        adda.l    #$5e,a2
        lea.l     option_buffer.l,a3
        move.w    #$d,d4
        clr.w     d5
build_record_option_list_com23_scan_next_option:
        ; Scan one record option.
        tst.b     (a2)+
        beq.b     build_record_option_list_com23_advance_option
        bsr.w     preserved_frame_transfer
        move.b    #$d,d3
        sub.b     d4,d3
        move.b    d3,(a3)+
        add.w     d6,d0
        addq.w    #$1,d5
build_record_option_list_com23_advance_option:
        adda.w    d6,a1
        dbra      d4,build_record_option_list_com23_scan_next_option
        move.b    #$ff,(a3)
        move.w    d5,selected_option.l
        tst.w     d5
        beq.w     build_record_option_list_com23_empty_option_list
        move.w    #$c20c,option_state_a.l
        move.w    saved_column.l,d0
        lsl.w     #$1,d0
        move.b    d0,option_state_b.l
        lsl.w     #$1,d5
        move.b    d5,option_state_c.l
        move.w    #$e4c0,option_display_code.l
        bsr.w     lookup_record_option
        andi.w    #$fffe,sr
        rts
build_record_option_list_com23_empty_option_list:
        ; Report the original empty-list result.
        ori.w     #$1,sr
        rts

build_record_option_list_com23_end:
        ifne    build_record_option_list_com23_end-build_record_option_list_com23-$a2
        fail    "build_record_option_list_com23 size changed"
        endif
