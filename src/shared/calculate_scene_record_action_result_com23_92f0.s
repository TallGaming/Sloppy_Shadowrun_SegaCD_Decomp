; Shadowrun Sega CD -- Calculate an acting-record action result for the scene.
;
; Reference COM_23.P [0x92F0,0x9310), 32 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff92f0

acting_record                  equ     $00ffc3ba
action_result                  equ     $00ffc3d0
scene_state_index              equ     $00ffc622

calculate_scene_record_action_result_com23_92f0:
        ; Calculate an acting-record action result for the scene.
        movea.l   acting_record.l,a1
        adda.l    #$5e,a1
        move.w    scene_state_index.l,d0
        clr.w     d1
        move.b    (a1,d0.w),d1
        move.w    d1,action_result.l
        rts

calculate_scene_record_action_result_com23_92f0_end:
        ifne    calculate_scene_record_action_result_com23_92f0_end-$00ff9310
        fail    "calculate_scene_record_action_result_com23_92f0 size changed"
        endif
