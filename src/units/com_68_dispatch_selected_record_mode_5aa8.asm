; Shadowrun Sega CD -- COM_68.P Dispatch a selected-record mode to the mapped game-state handler.
;
; Canonical [0x5AA8,0x5AE0), 56 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x5AA2 enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff5aa8

first_record_pointer           equ     $0021abda
selected_record_mode_index     equ     $0021abec
com_68_mode_pair_record_values_a7fe_entry equ     $00ffa7fe
existing_overlay_helper_aaba   equ     $00ffaaba
com_68_mode_four_decoded_values_abfe_entry equ     $00ffabfe

com_68_dispatch_selected_record_mode_5aa8:
        ; Dispatch a selected-record mode to the mapped game-state handler.
        movea.l   first_record_pointer.l,a1
        cmpi.w    #$1,selected_record_mode_index.l
        beq.w     com_68_mode_pair_record_values_a7fe_entry
        cmpi.w    #$2,selected_record_mode_index.l
        beq.w     com_68_mode_pair_record_values_a7fe_entry
        cmpi.w    #$3,selected_record_mode_index.l
        beq.w     existing_overlay_helper_aaba
        cmpi.w    #$4,selected_record_mode_index.l
        beq.w     com_68_mode_four_decoded_values_abfe_entry
        rts

com_68_dispatch_selected_record_mode_5aa8_end:
        ifne    com_68_dispatch_selected_record_mode_5aa8_end-$00ff5ae0
        fail    "com_68_dispatch_selected_record_mode_5aa8 size changed"
        endif
