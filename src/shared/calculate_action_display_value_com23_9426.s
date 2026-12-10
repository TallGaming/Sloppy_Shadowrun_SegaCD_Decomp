; Shadowrun Sega CD -- Calculate an action display value from the action input and value table.
;
; Reference COM_23.P [0x9426,0x9454), 46 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff9426

action_value_table             equ     $00ff8ae4
action_input_word              equ     $00ffc3d8
action_display_value           equ     $00ffc3e4
action_word_62e                equ     $00ffc62e

calculate_action_display_value_com23_9426:
        ; Calculate an action display value from the action input and value table.
        clr.w     action_display_value.l
        move.w    action_input_word.l,d0
        lsr.w     #$1,d0
        move.w    action_word_62e.l,d1
        sub.w     d0,d1
        bpl.b     .lookup_action_value
        rts
.lookup_action_value:
        clr.w     d0
        lea.l     action_value_table.l,a2
        move.b    (a2,d1.w),d0
        move.w    d0,action_display_value.l
        rts

calculate_action_display_value_com23_9426_end:
        ifne    calculate_action_display_value_com23_9426_end-$00ff9454
        fail    "calculate_action_display_value_com23_9426 size changed"
        endif
