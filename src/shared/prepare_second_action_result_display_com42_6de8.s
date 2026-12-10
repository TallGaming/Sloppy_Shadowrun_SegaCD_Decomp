; Shadowrun Sega CD -- prepare second action result display com42 6de8.
;
; Reference COM_42.P [0x6DE8,0x6DF6), 14 bytes.
; All 6 exact game occurrences have mapped direct callers.
; Matched record, option or grid data establishes game-code provenance.
; Table, record and display bounds remain unproven.

        org     $00ff6de8

second_action_result          equ     $00ffc4e2
prepare_action_display        equ     $00ff6e00

prepare_second_action_result_display_com42_6de8:
        ; Pass the second action result to the existing display helper.
        move.w  #8,d0
        move.w  second_action_result.l,d1
        bra.w   prepare_action_display

prepare_second_action_result_display_com42_6de8_end:
        ifne    prepare_second_action_result_display_com42_6de8_end-$00ff6df6
        fail    "prepare_second_action_result_display_com42_6de8 size changed"
        endif
