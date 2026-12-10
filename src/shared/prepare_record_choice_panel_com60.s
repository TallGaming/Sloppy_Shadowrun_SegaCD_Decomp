; Prepare the record-choice panel for COM_60.
; COM_60.P [0x79DC,0x7A0E); 50 bytes in 2 game images.
; Call the existing panel helpers and draw two choice-state bytes at
; selected display positions. Matched choice-panel code uses the same
; state and display helpers. Input and display bounds remain unproven.

        org     $00ff79dc

panel_descriptor               equ     $0021ab64
first_choice_value             equ     $0021ab02
second_choice_value            equ     $0021ab03
prepare_panel_state            equ     $00ffaf70
handle_panel_descriptor        equ     $00ff7b9a
draw_record_panel_header       equ     $00ff7b4e
draw_record_value              equ     $00ff71ec

prepare_record_choice_panel_com60:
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

prepare_record_choice_panel_com60_end:
        ifne    prepare_record_choice_panel_com60_end-prepare_record_choice_panel_com60-$32
        fail    "prepare_record_choice_panel_com60 size changed"
        endif
