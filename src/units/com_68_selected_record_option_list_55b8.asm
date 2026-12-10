; Shadowrun Sega CD -- COM_68.P selected-record option list at +0x55B8
;
; Canonical [0x55B8,0x5656), 158 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x540C enter this routine. Its layout
; and game-record state match the maintained source in the related overlay.
; Internal entry +$40 has a mapped branch at +0x56BE. At that entry,
; A1/A2/A3 and counters are supplied by the caller.
; Referenced helper and table bodies remain outside this unit. Record,
; list and display bounds and runtime remain unproven.

        org     $00ff55b8

display_column                 equ     $00ffc35c
display_row                    equ     $00ffc35e
saved_column                   equ     $00ffcd8e
saved_row                      equ     $00ffcd90
display_buffer                 equ     $00204400
selected_record                equ     $0021abd4
option_buffer                  equ     $00ffcdea
option_state_a                 equ     $00ffcda4
option_state_b                 equ     $00ffcda6
option_state_c                 equ     $00ffcda7
option_display_code            equ     $00ffcda8
preserved_frame_transfer       equ     $00ff41fa
lookup_selected_record_field   equ     $00ff5714

com_68_selected_record_option_list_55b8:
        ; Prepare display coordinates and selected-record data.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        lea.l     display_buffer.l,a1
        move.w    #$9800,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        movea.l   selected_record.l,a2
        adda.l    #$67,a2
        lea.l     option_buffer.l,a3
        move.w    #$7,d4
com_68_selected_record_option_list_55b8_scan_options_entry:
        ; Internal entry: scan the caller-provided option data.
        clr.w     d3
        clr.w     d5
com_68_selected_record_option_list_55b8_scan_next_option:
        tst.b     (a2)+
        beq.b     com_68_selected_record_option_list_55b8_advance_option
        bsr.w     preserved_frame_transfer
        move.b    d3,(a3)+
        add.w     d6,d0
        addq.w    #$1,d5
com_68_selected_record_option_list_55b8_advance_option:
        addq.w    #$1,d3
        adda.w    d6,a1
        dbra      d4,com_68_selected_record_option_list_55b8_scan_next_option
        ; Terminate the option list and prepare its display.
        move.b    #$ff,(a3)
        move.w    d5,$42(a0)
        tst.w     d5
        beq.w     com_68_selected_record_option_list_55b8_empty_option_list
        move.w    #$c20c,option_state_a.l
        move.w    saved_column.l,d0
        lsl.w     #$1,d0
        move.b    d0,option_state_b.l
        lsl.w     #$1,d5
        move.b    d5,option_state_c.l
        move.w    #$e4c0,option_display_code.l
        bsr.w     lookup_selected_record_field
        andi.w    #$fffe,sr
        rts
com_68_selected_record_option_list_55b8_empty_option_list:
        ; Report the original empty-list result.
        ori.w     #$1,sr
        rts

com_68_selected_record_option_list_55b8_end:
        ifne    com_68_selected_record_option_list_55b8_end-$00ff5656
        fail    "com_68_selected_record_option_list_55b8 size changed"
        endif
