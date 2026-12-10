; Shadowrun Sega CD -- COM_68.P record bit-option list at +0x54FA
;
; Canonical [0x54FA,0x558E), 148 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x536E enter this routine. Its layout
; and game-record state match the maintained source in the related overlay.
; Referenced helper and table bodies remain outside this unit. Record,
; list and display bounds and runtime remain unproven.

        org     $00ff54fa

display_column                 equ     $00ffc35c
display_row                    equ     $00ffc35e
saved_column                   equ     $00ffcd8e
saved_row                      equ     $00ffcd90
display_buffer                 equ     $00204400
selected_record                equ     $0021abd4
option_buffer                  equ     $00ffcde2
option_state_a                 equ     $00ffcd9c
option_state_b                 equ     $00ffcd9e
option_state_c                 equ     $00ffcd9f
option_display_code            equ     $00ffcda0
selected_option                equ     $00ffceca
preserved_frame_transfer       equ     $00ff41fa
lookup_record_bit_option       equ     $00ff56c2

com_68_record_bit_option_list_54fa:
        ; Load the selected record and prepare the display.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        movea.l   selected_record.l,a2
        move.b    $46(a2),d2
        lea.l     display_buffer.l,a1
        move.w    #$5000,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        lea.l     option_buffer.l,a3
        move.w    #$7,d4
        clr.w     d5
com_68_record_bit_option_list_54fa_scan_next_bit:
        ; Test each bit and stage enabled options.
        lsr.w     #$1,d2
        bcc.b     com_68_record_bit_option_list_54fa_advance_option
        bsr.w     preserved_frame_transfer
        move.b    #$7,d3
        sub.b     d4,d3
        move.b    d3,(a3)+
        add.w     d6,d0
        addq.w    #$1,d5
com_68_record_bit_option_list_54fa_advance_option:
        adda.w    d6,a1
        dbra      d4,com_68_record_bit_option_list_54fa_scan_next_bit
        ; Terminate the list and publish selection fields.
        move.b    #$ff,(a3)
        move.w    d5,$42(a0)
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

com_68_record_bit_option_list_54fa_end:
        ifne    com_68_record_bit_option_list_54fa_end-$00ff558e
        fail    "com_68_record_bit_option_list_54fa size changed"
        endif
