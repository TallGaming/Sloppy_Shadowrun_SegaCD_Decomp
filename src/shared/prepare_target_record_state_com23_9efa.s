; Shadowrun Sega CD -- Prepare the target record and its action state.
;
; Reference COM_23.P [0x9EFA,0x9F24), 42 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff9efa

target_record                  equ     $00ffc3c0
existing_action_helper_335a    equ     $00ff335a
existing_action_helper_33be    equ     $00ff33be

prepare_target_record_state_com23_9efa:
        ; Prepare the target record and its action state.
        movea.l   target_record.l,a1
        bsr.w     existing_action_helper_33be
        lsr.w     #$1,d0
        move.b    d0,$30(a0)
        clr.b     d1
        move.b    $32(a0),d1
        mulu.w    d1,d0
        add.b     $33(a0),d0
        move.b    d0,$31(a0)
        move.b    d0,$9(a0)
        bsr.w     existing_action_helper_335a
        rts

prepare_target_record_state_com23_9efa_end:
        ifne    prepare_target_record_state_com23_9efa_end-$00ff9f24
        fail    "prepare_target_record_state_com23_9efa size changed"
        endif
