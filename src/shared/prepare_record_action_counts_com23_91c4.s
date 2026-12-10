; Shadowrun Sega CD -- Prepare record action counts from the current action value.
;
; Reference COM_23.P [0x91C4,0x91E6), 34 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff91c4

action_value_count             equ     $00ffc3da
primary_action_count           equ     $00ffc3dc
extra_action_count             equ     $00ffc3de

prepare_record_action_counts_com23_91c4:
        ; Prepare record action counts from the current action value.
        clr.w     d0
        move.b    $4a(a1),d0
        clr.w     d1
        move.b    $6e(a1),d1
        move.w    d0,primary_action_count.l
        move.w    d1,extra_action_count.l
        add.w     d1,d0
        move.w    d0,action_value_count.l
        rts

prepare_record_action_counts_com23_91c4_end:
        ifne    prepare_record_action_counts_com23_91c4_end-$00ff91e6
        fail    "prepare_record_action_counts_com23_91c4 size changed"
        endif
