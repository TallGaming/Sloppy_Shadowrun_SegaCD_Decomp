; Shadowrun Sega CD -- SRUN_A.P table-selected operand path
;
; Canonical [0x5F56,0x5F8E), runtime $00FF5F56-$00FF5F8E.
; Entry 5 of the pointer table at +0x4F82. The +0x1F8C/+0x1F9A
; consumers scale the selection and JMP through the indexed pointer;
; the second consumer also fetches a longword script operand into D0.
;
; Pass the adjacent local block to preserved helper +0x314E. On carry
; clear, add D0 as left by that helper to the base stored at $FFCE8E.
; Set only D0.B and D1.B before calling preserved helper +0x460E, keeping
; A1 across that call. Then write a word through A1 and set $FFCEB0.
; Higher-level table/field/helper meanings are not assigned.
; The single-register MOVEM pair is intentional: MOVE.L would shorten
; the original encoding. Absolute-long operands and branch widths are fixed.

        org     $00ff5f56

local_block             equ     $00ff5f8e
record_helper           equ     $00ff314e
operand_helper          equ     $00ff460e
table_base_slot_ce8e    equ     $00ffce8e
overlay_flag_ceb0       equ     $00ffceb0

srun_a_table_operand_5f56:
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .apply_operand
        rts
.apply_operand:
        movea.l table_base_slot_ce8e.l,a2
        adda.l  d0,a2
        clr.b   d0
        move.b  #4,d1
        movem.l a1,-(sp)
        bsr.w   operand_helper
        movem.l (sp)+,a1
        move.w  #$0078,$0026(a1)
        move.b  #$ff,overlay_flag_ceb0.l
        rts

srun_a_table_operand_5f56_end:
        ifne    srun_a_table_operand_5f56_end-$00ff5f8e
        fail    "SRUN_A table operand size/layout changed"
        endif
