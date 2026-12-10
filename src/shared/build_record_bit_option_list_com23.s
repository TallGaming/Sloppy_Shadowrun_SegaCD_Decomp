; Build a record bit-option list for COM_23.
; COM_23.P [0x62B2,0x6342); 144 bytes in 2 game images.
; Scan selected-record byte +$79 and build the option buffer. Call the
; existing frame and record-value helpers. Record and display bounds
; remain unproven.

        org     $00ff62b2

display_column                 equ     $00ffb85c
display_row                    equ     $00ffb85e
saved_column                   equ     $00ffc28e
saved_row                      equ     $00ffc290
display_buffer                 equ     $00204400
selected_record                equ     $00ffc3b4
option_buffer                  equ     $00ffc326
option_state_a                 equ     $00ffc29c
option_state_b                 equ     $00ffc29e
option_state_c                 equ     $00ffc29f
option_display_code            equ     $00ffc2a0
selected_option                equ     $00ffc60e
preserved_frame_transfer       equ     $00ff344c
lookup_record_bit_option       equ     $00ff6422

build_record_bit_option_list_com23:
        ; Prepare the selected record and display.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        movea.l   selected_record.l,a2
        move.b    $79(a2),d2
        lea.l     display_buffer.l,a1
        move.w    #$5000,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        lea.l     option_buffer.l,a3
        move.w    #$7,d4
        clr.w     d5
build_record_bit_option_list_com23_scan_next_bit:
        ; Test each bit and stage the enabled options.
        lsr.w     #$1,d2
        bcc.b     build_record_bit_option_list_com23_advance_option
        bsr.w     preserved_frame_transfer
        move.b    #$7,d3
        sub.b     d4,d3
        move.b    d3,(a3)+
        add.w     d6,d0
        addq.w    #$1,d5
build_record_bit_option_list_com23_advance_option:
        adda.w    d6,a1
        dbra      d4,build_record_bit_option_list_com23_scan_next_bit
        move.b    #$ff,(a3)
        move.w    d5,selected_option.l
        move.w    #$c104,option_state_a.l
        move.w    saved_column.l,d0
        lsl.w     #$1,d0
        move.b    d0,option_state_b.l
        lsl.w     #$1,d5
        move.b    d5,option_state_c.l
        move.w    #$e280,option_display_code.l
        bsr.w     lookup_record_bit_option
        rts

build_record_bit_option_list_com23_end:
        ifne    build_record_bit_option_list_com23_end-build_record_bit_option_list_com23-$90
        fail    "build_record_bit_option_list_com23 size changed"
        endif
