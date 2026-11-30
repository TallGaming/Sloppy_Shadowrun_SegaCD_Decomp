; Shadowrun Sega CD -- SRUN_A.P indexed state marks at +0x169C
;
; Canonical [0x169C,0x16D4), runtime $00FF169C-$00FF16D4. Bits 0 and 1 of
; $FFC89E independently enable writes. For each set bit, the corresponding
; byte index from $FFC89C or $FFC89D selects a slot in $FFC8A0, where this
; routine stores byte value 2. The direct caller at +0x0CA4 invokes this
; after the local input/state helper at +0x42DC. The two indexed fields and
; their caller establish an overlay-specific state update; their gameplay
; meanings remain unnamed. Runtime behavior is unobserved.
        org     $00ff169c

state_mark_table       equ $00ffc8a0
state_mark_mask        equ $00ffc89e
state_mark_index_0     equ $00ffc89c
state_mark_index_1     equ $00ffc89d

srun_a_indexed_state_marks_169c:
        lea.l   state_mark_table.l,a2
        btst.b  #$00,state_mark_mask.l
        beq.b   .check_second
        clr.w   d0
        move.b  state_mark_index_0.l,d0
        move.b  #$02,(a2,d0.w)

.check_second:
        btst.b  #$01,state_mark_mask.l
        beq.b   .done
        clr.w   d0
        move.b  state_mark_index_1.l,d0
        move.b  #$02,(a2,d0.w)
.done:
        rts

srun_a_indexed_state_marks_169c_end:
        ifne    srun_a_indexed_state_marks_169c_end-$00ff16d4
        fail    "SRUN_A indexed state marks size/layout changed"
        endif
