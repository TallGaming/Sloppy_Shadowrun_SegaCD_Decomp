; Shadowrun Sega CD -- Update the record action result from the scene state.
;
; Reference COM_23.P [0x93DA,0x9400), 38 bytes in two game images.
; Both occurrences have mapped direct callers. Named selected-record,
; action and grid fields support the game-code provenance.
; Relative helper targets are mapped in both occurrences.
; Record, table and buffer bounds and runtime behavior remain unproven.

        org     $00ff93da

acting_record                  equ     $00ffc3ba
action_result                  equ     $00ffc3d0
scene_state_index              equ     $00ffc622
action_word_62c                equ     $00ffc62c

update_record_action_result_with_scene_com23_93da:
        ; Update the record action result from the scene state.
        movea.l   acting_record.l,a1
        adda.l    #$5e,a1
        move.w    scene_state_index.l,d0
        clr.w     d1
        move.b    (a1,d0.w),d1
        add.w     action_word_62c.l,d1
        move.w    d1,action_result.l
        rts

update_record_action_result_with_scene_com23_93da_end:
        ifne    update_record_action_result_with_scene_com23_93da_end-$00ff9400
        fail    "update_record_action_result_with_scene_com23_93da size changed"
        endif
