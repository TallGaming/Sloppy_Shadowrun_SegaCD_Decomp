; Shadowrun Sega CD -- srun m prepare record selection value 6a66.
;
; Reference SRUN_M.PRG [0x6A66,0x6A8C), 38 bytes in
; 1 game occurrence(s). Every occurrence has a mapped direct caller.
; Selected-record, action, option or grid state establishes game provenance.
; Referenced helpers and data remain separate. Bounds and runtime are unproven.

        org     $00ff6a66

record_group_index             equ     $00ffcf54
record_selection_index         equ     $00ffced4
selection_value_table          equ     $00ff6a8c

srun_m_prepare_record_selection_value_6a66:
        ; Select a task value from the record group and selection indices.
        move.w  #$128,$e(a0)
        move.w  record_group_index.l,d0
        lsl.w   #2,d0
        move.w  record_selection_index.l,d1
        lsl.w   #1,d1
        add.w   d1,d0
        lea.l   selection_value_table.l,a2
        move.w  (a2,d0.w),$a(a0)
        rts

srun_m_prepare_record_selection_value_6a66_end:
        ifne    srun_m_prepare_record_selection_value_6a66_end-$00ff6a8c
        fail    "srun_m_prepare_record_selection_value_6a66 size changed"
        endif
