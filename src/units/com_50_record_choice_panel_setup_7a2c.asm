; Shadowrun Sega CD -- COM_50.P record-choice panel setup at +0x7A2C
;
; Canonical [0x7A2C,0x7A5E), 50 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6D5E enter this routine. Its layout
; and record-choice state match the maintained COM_30 panel path.
; It calls existing panel helpers and draws two choice values.
; Record and helper bounds and runtime behavior remain unproven.

        org     $00ff7a2c

panel_descriptor               equ     $0021ab64
first_choice_value             equ     $0021ab02
second_choice_value            equ     $0021ab03
prepare_panel_state            equ     $00ffb2dc
handle_panel_descriptor        equ     $00ff7bea
draw_record_panel_header       equ     $00ff7b9e
draw_record_value              equ     $00ff723c

com_50_record_choice_panel_setup_7a2c:
        ; Prepare the choice panel.
        bsr.w     prepare_panel_state
        lea.l     panel_descriptor.l,a1
        bsr.w     handle_panel_descriptor
        move.w    #$c610,d5
        bsr.w     draw_record_panel_header
        ; Draw the two choice-state values.
        move.w    #$c7b0,d5
        move.b    first_choice_value.l,d0
        bsr.w     draw_record_value
        move.w    #$c8b0,d5
        move.b    second_choice_value.l,d0
        bra.w     draw_record_value

com_50_record_choice_panel_setup_7a2c_end:
        ifne    com_50_record_choice_panel_setup_7a2c_end-$00ff7a5e
        fail    "com_50_record_choice_panel_setup_7a2c size changed"
        endif
