; Shadowrun Sega CD -- SRUN_A.P pointer-table handler at +0x54D8
;
; Canonical code range [0x54D8,0x5520), runtime $00FF54D8-$00FF5520.
; The 32-bit pointer at +0x5020 in the validated table [+0x5008,+0x5028)
; selects this entry. Its zero-D1 path branches to +0x55F6, the separate
; sibling entry named by the table pointer at +0x5024. That tail target is
; intentionally outside this source range. The nonzero path passes the
; local block +0x5520 to preserved helper +0x314E and, when carry is clear,
; writes the listed literal fields and flags. Their gameplay meanings are
; unverified; no names are assigned to the record fields.
;
; Boundary review follows the complete conditional CFG while treating the
; independently indexed +0x55F6 root as a known entry. The local block at
; +0x5520 is reached by LEA as helper data, not by code fallthrough; the
; nonzero path ends at RTS +0x551E. Exact bytes and aligned instruction
; signature each occur once across the 46 verified executable-bearing files.
; Game-specific ownership is inferred from this overlay-local pointer table,
; the table-selected state setup, and unique code; helper bodies are kept.

        org     $00ff54d8

local_block             equ     $00ff5520
sibling_table_handler   equ     $00ff55f6
record_helper           equ     $00ff314e
state_dispatch          equ     $00ff42dc
overlay_flag_c414       equ     $00ffc414
overlay_flag_c415       equ     $00ffc415

srun_a_table_handler_54d8:
        tst.l   d1
        beq.w   sibling_table_handler
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .set_fields
        rts
.set_fields:
        move.l  #$00080000,$0012(a1)
        move.b  #$02,$0006(a1)
        move.w  #$001c,$0026(a1)
        move.w  #$0008,$0028(a1)
        move.w  #$0004,d0
        bsr.w   state_dispatch
        move.b  #$ff,overlay_flag_c414.l
        move.b  #$ff,overlay_flag_c415.l
        rts

srun_a_table_handler_54d8_end:
        ifne    srun_a_table_handler_54d8_end-$00ff5520
        fail    "SRUN_A pointer-table handler size/layout changed"
        endif
