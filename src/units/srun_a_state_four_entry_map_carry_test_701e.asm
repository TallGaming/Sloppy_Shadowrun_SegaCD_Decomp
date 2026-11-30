; Shadowrun Sega CD -- SRUN_A.P four-entry state-map carry test at +0x701E
;
; Canonical [0x701E,0x7052), runtime $00FF701E-$00FF7052. The sole incoming
; call is from +0x6E90 in Ghidra function +0x66EC, whose entry is rooted by
; pointer table +0x4FC2. The caller checks C and writes 2 to $FFC020 when
; this routine finds a match. This helper reads the current word at $FFCFF4,
; maps it through the local byte table at $FF70A4, and compares the result
; against four bytes beginning at $21AB08. It sets C on a match and clears C
; when no entry matches. The caller/state path supports inferred
; game-specific ownership; state and table meanings and runtime remain
; unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff701e

current_state_word  equ     $00ffcff4
state_code_map      equ     $00ff70a4
comparison_values   equ     $0021ab08

srun_a_state_four_entry_map_carry_test_701e:
        move.w  current_state_word,d0
        lea     state_code_map,a2
        move.b  (a2,d0.w),d1
        lea     comparison_values,a1
        move.w  #$0003,d6

        clr.w   d0
.load_entry:
        move.b  (a1)+,d0
        cmp.b   (a2,d0.w),d1
        beq.s   .matched
        dbf     d6,.load_entry
        andi.w  #$fffe,sr
        rts

.matched:
        ori.w   #$0001,sr
        rts

srun_a_state_four_entry_map_carry_test_701e_end:
        ifne    srun_a_state_four_entry_map_carry_test_701e_end-$00ff7052
        fail    "SRUN_A state four-entry map carry test size/layout changed"
        endif
