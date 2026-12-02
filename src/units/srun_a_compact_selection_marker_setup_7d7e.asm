; SRUN_A.P [7D7E,7D98), 26 bytes.
; Set alternate selection marker style A and screen word C40A with record
; word 44=2. Caller 652A immediately precedes maintained compact state-list
; builder 6680 in the same menu workflow. Tail A7F2 combines record cursor
; 40 and marker word 44 with command 9100 before preserved service 42DC.
; Shared marker globals and the local state-list contract support inferred
; game ownership; signature recurrence is within SRUN_A only. Helpers
; preserved; exact field semantics, supplier and runtime unknown.
        org $FF7D7E
srun_a_compact_selection_marker_setup_7d7e:
        move.b    #$a,($ffcda6).l
        move.w    #$c40a,($ffcda4).l
        move.w    #$2,$44(a0)
        bra.w     $ffa7f2
        ifne *-$FF7D98
        fail "srun_a_compact_selection_marker_setup_7d7e end mismatch"
        endif
