; Shadowrun Sega CD -- SRUN_A.P selection-value check at +0x65D2
;
; Canonical [0x65D2,0x661C), runtime $00FF65D2-$00FF661C. Pointer slot
; +0x4FBE in the local table at +0x4F82 selects dispatcher +0x635E. Its
; compare chain branches here at +0x637A for case value four. The handler
; reads the current selection from $FFCF F4, calls the existing +0xB936 and
; +0x7D98 helpers, and uses their carry result plus the selected byte in
; $FFC2A7 to write one of three values to $FFC030. The following state-value
; handler at +0x661C is a separate dispatcher case. Numeric and status
; meanings remain unnamed. This table-selected action flow and use of the
; overlay-local selection state support inferred game-specific ownership.
; Runtime behavior is unobserved; helper bodies remain unauthored.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff65d2

selected_value_index equ     $00ffcff4
state_value_table    equ     $00ffc2a7
selection_check      equ     $00ffb936
selection_status     equ     $00ffc030
value_test_helper    equ     $00ff7d98

srun_a_selection_value_check_65d2:
        move.w  selected_value_index.l,d0
        bsr.w   selection_check
        move.w  #$03e8,d0
        bsr.w   value_test_helper
        bcc.s   srun_a_selection_value_check_test_byte
        move.w  #$0001,selection_status.l
        rts

srun_a_selection_value_check_test_byte:
        lea.l   state_value_table.l,a1
        move.w  selected_value_index.l,d0
        move.b  (a1,d0.w),d1
        addq.b  #$01,d1
        cmpi.b  #$07,d1
        bcc.s   srun_a_selection_value_check_high
        move.w  #$0000,selection_status.l
        rts

srun_a_selection_value_check_high:
        move.w  #$0002,selection_status.l
        rts

srun_a_selection_value_check_65d2_end:
        ifne    srun_a_selection_value_check_65d2_end-$00ff661c
        fail    "SRUN_A selection-value check size/layout changed"
        endif
