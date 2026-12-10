; Build the record-option display for COM_23.
; COM_23.P [0x846A,0x8518); 174 bytes in 2 game images.
; Use the record-choice index and option buffer to prepare the display.
; Call the preserved frame helper and the existing option lookup.
; The matched record-option list supplies the buffer. Bounds remain
; unproven.

        org     $00ff846a

display_column                 equ     $00ffb85c
display_row                    equ     $00ffb85e
saved_column                   equ     $00ffc28e
saved_row                      equ     $00ffc290
choice_index                   equ     $00ffc2b8
choice_state_table             equ     $00ffc2c8
record_option_buffer           equ     $00ffc32e
display_buffer                 equ     $00204400
overlay_choice_table           equ     $00ffb232
display_value_table            equ     $00ff87dc
display_state_a                equ     $00ffc29c
display_state_b                equ     $00ffc29e
display_state_c                equ     $00ffc29f
display_state_d                equ     $00ffc2a0
preserved_frame_transfer       equ     $00ff344c
lookup_display_option          equ     $00ff856c

build_record_option_display_com23:
        ; Prepare the selected record-option display.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        move.w    choice_index.l,d0
        lsl.w     #$1,d0
        lea.l     choice_state_table.l,a2
        move.w    (a2,d0.w),d2
        lea.l     display_buffer.l,a1
        move.w    #$a000,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        cmpi.w    #$2,choice_index.l
        bne.b     build_record_option_display_com23_option_source_ready
        move.w    overlay_choice_table.l,d7
        bclr    d7,d2
build_record_option_display_com23_option_source_ready:
        lea.l     record_option_buffer.l,a3
        move.w    #$f,d4
        clr.w     d5
build_record_option_display_com23_next_option_bit:
        ; Draw the next enabled option.
        lsr.w     #$1,d2
        bcc.b     build_record_option_display_com23_advance_option
        bsr.w     preserved_frame_transfer
        move.b    #$f,d3
        sub.b     d4,d3
        move.b    d3,(a3)+
        add.w     d6,d0
        addq.w    #$1,d5
build_record_option_display_com23_advance_option:
        adda.w    d6,a1
        dbra      d4,build_record_option_display_com23_next_option_bit
        move.b    #$ff,(a3)
        move.w    d5,$42(a0)
        move.w    saved_column.l,d0
        lsl.w     #$1,d0
        move.b    d0,display_state_b.l
        lsl.w     #$1,d5
        move.b    d5,display_state_c.l
        lea.l     display_value_table.l,a2
        move.w    (a2,d5.w),display_state_a.l
        move.w    #$e500,display_state_d.l
        bsr.w     lookup_display_option
        rts

build_record_option_display_com23_end:
        ifne    build_record_option_display_com23_end-build_record_option_display_com23-$ae
        fail    "build_record_option_display_com23 size changed"
        endif
