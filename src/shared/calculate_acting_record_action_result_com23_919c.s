; Shadowrun Sega CD -- Calculate an action result from the acting record.
;
; Reference COM_23.P [0x919C,0x91C4), 40 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff919c

acting_record                  equ     $00ffc3ba
action_result                  equ     $00ffc3d0
existing_action_helper_8c72    equ     $00ff8c72
existing_action_helper_8dba    equ     $00ff8dba

calculate_acting_record_action_result_com23_919c:
        ; Calculate an action result from the acting record.
        movea.l   acting_record.l,a1
        clr.w     d0
        move.b    $42(a1),d0
        bsr.w     existing_action_helper_8dba
        add.w     d1,d0
        bsr.w     existing_action_helper_8c72
        sub.w     d2,d0
        bmi.b     .clamp_to_one
        bne.b     .store_action_result
.clamp_to_one:
        move.w    #$1,d0
.store_action_result:
        move.w    d0,action_result.l
        rts

calculate_acting_record_action_result_com23_919c_end:
        ifne    calculate_acting_record_action_result_com23_919c_end-$00ff91c4
        fail    "calculate_acting_record_action_result_com23_919c size changed"
        endif
