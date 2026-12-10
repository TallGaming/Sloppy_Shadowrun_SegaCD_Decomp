; Build the record bit-option display for COM_23.
; COM_23.P [0x839E,0x8434); 150 bytes in 2 game images.
; Prepare the display from the matched record bit-option buffer, then
; call the preserved frame helper and existing option lookup. Record,
; buffer and display bounds remain unproven.

        org     $00ff839e

display_column                 equ     $00ffb85c
display_row                    equ     $00ffb85e
saved_column                   equ     $00ffc28e
saved_row                      equ     $00ffc290
choice_bits                    equ     $00ffc2c6
record_option_buffer           equ     $00ffc326
selected_option                equ     $00ffc60e
display_buffer                 equ     $00204400
display_value_table            equ     $00ff87ce
display_state_a                equ     $00ffc294
display_state_b                equ     $00ffc296
display_state_c                equ     $00ffc297
display_state_d                equ     $00ffc298
preserved_frame_transfer       equ     $00ff344c
lookup_display_bit_option      equ     $00ff8524

build_record_bit_option_display_com23:
        ; Prepare the selected record bit-option display.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        move.w    choice_bits.l,d2
        lea.l     display_buffer.l,a1
        move.w    #$9000,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        lea.l     record_option_buffer.l,a3
        move.w    #$5,d4
        clr.w     d5
build_record_bit_option_display_com23_next_option_bit:
        ; Draw the next enabled option.
        lsr.w     #$1,d2
        bcc.b     build_record_bit_option_display_com23_advance_option
        bsr.w     preserved_frame_transfer
        move.b    #$5,d3
        sub.b     d4,d3
        move.b    d3,(a3)+
        add.w     d6,d0
        addq.w    #$1,d5
build_record_bit_option_display_com23_advance_option:
        adda.w    d6,a1
        dbra      d4,build_record_bit_option_display_com23_next_option_bit
        move.b    #$ff,(a3)
        move.w    d5,$42(a0)
        move.w    d5,selected_option.l
        move.w    saved_column.l,d0
        lsl.w     #$1,d0
        move.b    d0,display_state_b.l
        lsl.w     #$1,d5
        move.b    d5,display_state_c.l
        lea.l     display_value_table.l,a2
        move.w    (a2,d5.w),display_state_a.l
        move.w    #$e480,display_state_d.l
        bsr.w     lookup_display_bit_option
        rts

build_record_bit_option_display_com23_end:
        ifne    build_record_bit_option_display_com23_end-build_record_bit_option_display_com23-$96
        fail    "build_record_bit_option_display_com23 size changed"
        endif
