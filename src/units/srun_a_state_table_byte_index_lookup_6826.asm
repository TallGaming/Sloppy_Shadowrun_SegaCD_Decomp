; Shadowrun Sega CD -- SRUN_A.P state-table byte index lookup at +0x6826
;
; Canonical [0x6826,0x6852), runtime $00FF6826-$00FF6852. This routine
; reads the selector byte at $FFC038, scans bytes at $FFCDE2 until sentinel
; $FF, and compares each entry with the selector. A match stores the
; zero-based index at A0+$40; reaching the sentinel stores zero at A0+$42.
; The direct caller at +0x67BC is in callback block +0x67A2, whose address is
; passed in A1 to helper +0x314E at +0x6774. That callback setup is inside
; Ghidra function +0x66EC, which is reached by pointer table +0x4FC2. The
; local game-state inputs and outputs support inferred game-specific
; ownership; table and record meanings and runtime behavior remain unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff6826

state_selector_byte equ $00ffc038
state_table_bytes   equ $00ffcde2

srun_a_state_table_byte_index_lookup_6826:
        move.w  state_selector_byte,d0
        lea     state_table_bytes,a2
        clr.w   d1

.scan:
        move.b  (a2)+,d2
        cmpi.b  #$ff,d2
        beq.s   .no_match
        cmp.b   d2,d0
        beq.s   .found
        addq.w  #$0001,d1
        bra.s   .scan

.found:
        move.w  d1,$0040(a0)
        rts

.no_match:
        move.w  #$0000,$0042(a0)
        rts

srun_a_state_table_byte_index_lookup_6826_end:
        ifne    srun_a_state_table_byte_index_lookup_6826_end-$00ff6852
        fail    "SRUN_A state-table byte index lookup size/layout changed"
        endif
