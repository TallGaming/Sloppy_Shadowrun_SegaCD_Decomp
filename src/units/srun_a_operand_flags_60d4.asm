; Shadowrun Sega CD -- SRUN_A.P indirect operand/flag handler
;
; Canonical [0x60D4,0x6104), runtime $00FF60D4-$00FF6104.
; Entry 8 of the 23-longword dispatch table at +0x4F82. Consumers at
; +0x1F8C/+0x1F9A scale D0 by four, fetch the pointer and JMP (A2).
; The second consumer fetches a longword script operand before the jump.
;
; Give the preserved +0x314E helper the adjacent local base +0x6104.
; On carry set, return without publishing changes. On carry clear, shift
; D0's low word left by eight, store that word at $FFCF96, set $FFCF98
; to one and set both overlay flag bytes. Field meanings are unverified.
; Explicit absolute-long operands and branch sizes retain exact encoding.

        org     $00ff60d4

local_base              equ     $00ff6104
record_helper           equ     $00ff314e
operand_word_cf96       equ     $00ffcf96
state_word_cf98         equ     $00ffcf98
overlay_flag_c414       equ     $00ffc414
overlay_flag_c415       equ     $00ffc415

srun_a_operand_flags_60d4:
        lea.l   local_base.l,a1
        bsr.w   record_helper
        bcc.b   .publish_fields
        rts
.publish_fields:
        lsl.w   #8,d0
        move.w  d0,operand_word_cf96.l
        move.w  #1,state_word_cf98.l
        move.b  #$ff,overlay_flag_c414.l
        move.b  #$ff,overlay_flag_c415.l
        rts

srun_a_operand_flags_60d4_end:
        ifne    srun_a_operand_flags_60d4_end-$00ff6104
        fail    "SRUN_A operand/flag handler size/layout changed"
        endif
