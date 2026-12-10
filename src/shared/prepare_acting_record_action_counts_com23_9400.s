; Shadowrun Sega CD -- Prepare action counts from the acting record.
;
; Reference COM_23.P [0x9400,0x9426), 38 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff9400

acting_record                  equ     $00ffc3ba
action_value_count             equ     $00ffc3da
primary_action_count           equ     $00ffc3dc
extra_action_count             equ     $00ffc3de

prepare_acting_record_action_counts_com23_9400:
        ; Prepare action counts from the acting record.
        movea.l   acting_record.l,a1
        clr.w     d0
        move.b    $45(a1),d0
        move.w    #$4,d1
        move.w    d0,primary_action_count.l
        move.w    d1,extra_action_count.l
        add.w     d1,d0
        move.w    d0,action_value_count.l
        rts

prepare_acting_record_action_counts_com23_9400_end:
        ifne    prepare_acting_record_action_counts_com23_9400_end-$00ff9426
        fail    "prepare_acting_record_action_counts_com23_9400 size changed"
        endif
