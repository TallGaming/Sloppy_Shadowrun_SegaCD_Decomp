; Shadowrun Sega CD -- SRUN_A.P repeated-mask pass at +0x53A8
;
; Canonical [0x53A8,0x53D8), runtime $00FF53A8-$00FF53D8. Direct callers
; at +0x534A and +0x5384 set A0+$34 to overlay-local mask addresses
; +0x53D8 or +0x54B8 before entering here. For each of 576 rows, the loop
; reloads A4 from A0+$34, applies its eight longwords as an AND mask to the
; next 32-byte row at $204404, and writes the result at $209000. A2/A3
; advance across rows; A4 is deliberately reset each row to repeat the same
; 32-byte mask. On completion, A0+$34 advances by one 32-byte mask row.
; The caller data and the neighboring state handlers remain outside this
; unit. These literal memory roles are described without gameplay labels.
;
; The two local call sites, their distinct mask pointers and the fixed
; source/destination ranges support inferred game-specific ownership. Exact
; bytes and complete aligned instruction signature each occur once across
; the 46 verified executable-bearing files. Runtime remains unobserved.

        org     $00ff53a8

source_region           equ     $00204404
destination_region      equ     $00209000

srun_a_repeated_mask_pass_53a8:
        lea.l   source_region.l,a2
        lea.l   destination_region.l,a3
        move.w  #$023f,d7
.row:
        move.w  #$0007,d6
        movea.l $0034(a0),a4
.longword:
        move.l  (a2)+,d0
        and.l   (a4)+,d0
        move.l  d0,(a3)+
        dbra    d6,.longword
        dbra    d7,.row
        addi.l  #$00000020,$0034(a0)
        rts

srun_a_repeated_mask_pass_53a8_end:
        ifne    srun_a_repeated_mask_pass_53a8_end-$00ff53d8
        fail    "SRUN_A repeated-mask pass size/layout changed"
        endif
