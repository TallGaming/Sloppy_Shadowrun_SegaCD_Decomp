; Shadowrun Sega CD -- prepare selected record grid detail com23 558a.
;
; Reference COM_23.P [0x558A,0x55AE), 36 bytes
; in two game images. Both have mapped direct callers and a matched
; game-record caller or a mapped path from matched game-record code.
; Resource and record bounds and runtime behavior remain unproven.

        org     $00ff558a

action_state_73c               equ     $00ffc73c
existing_record_helper_5862    equ     $00ff5862
existing_record_helper_6df0    equ     $00ff6df0
existing_record_helper_55ae    equ     $00ff55ae

prepare_selected_record_grid_detail_com23_558a:
        ; Prepare the selected-record resource and action-grid state.
        bsr.w   existing_record_helper_5862
        clr.w   d0
        move.b  $7f(a1),d0
        bsr.w   existing_record_helper_6df0
        movea.l d0,a4
        move.w  #$ffff,d6
        addq.w  #1,d1
        move.w  #0,action_state_73c.l
        bsr.w   existing_record_helper_55ae
        rts

prepare_selected_record_grid_detail_com23_558a_end:
        ifne    prepare_selected_record_grid_detail_com23_558a_end-$00ff55ae
        fail    "prepare_selected_record_grid_detail_com23_558a size changed"
        endif
