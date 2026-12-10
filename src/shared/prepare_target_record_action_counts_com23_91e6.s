; Shadowrun Sega CD -- Prepare action counts from the target record.
;
; Reference COM_23.P [0x91E6,0x920C), 38 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff91e6

target_record                  equ     $00ffc3c0
action_value_count             equ     $00ffc3da
primary_action_count           equ     $00ffc3dc
extra_action_count             equ     $00ffc3de

prepare_target_record_action_counts_com23_91e6:
        ; Prepare action counts from the target record.
        movea.l   target_record.l,a1
        clr.w     d0
        move.b    $40(a1),d0
        move.w    #$0,d1
        move.w    d0,primary_action_count.l
        move.w    d1,extra_action_count.l
        add.w     d1,d0
        move.w    d0,action_value_count.l
        rts

prepare_target_record_action_counts_com23_91e6_end:
        ifne    prepare_target_record_action_counts_com23_91e6_end-$00ff920c
        fail    "prepare_target_record_action_counts_com23_91e6 size changed"
        endif
