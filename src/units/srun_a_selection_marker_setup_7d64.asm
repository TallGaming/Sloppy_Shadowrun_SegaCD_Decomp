; SRUN_A.P [7D64,7D7E), 26 bytes.
; Set marker style 12 and screen word C48E, record word 44=2, then tail
; to preserved selection-command helper 7C30. Caller 7886 is bracketed by
; maintained selection row renderer 7CA4 and list callback 7AD8 after
; maintained list builder 7944; caller 6C60 also references entry. This
; specific selection-list call/data contract supports inferred game ownership.
; Signature recurrence is within SRUN_A only. Helper preserved; supplier,
; marker field semantics and runtime remain unknown.
        org $FF7D64
srun_a_selection_marker_setup_7d64:
        move.b    #$12,($ffcda6).l
        move.w    #$c48e,($ffcda4).l
        move.w    #$2,$44(a0)
        bra.w     $ff7c30
        ifne *-$FF7D7E
        fail "srun_a_selection_marker_setup_7d64 end mismatch"
        endif
