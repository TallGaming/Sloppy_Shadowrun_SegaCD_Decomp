; Shadowrun Sega CD -- SRUN_A selection-row VDP pattern writer at +0x7D22
;
; Canonical [0x7D22,0x7D64), runtime $00FF7D22-$00FF7D64. The matched
; selection-row renderer at +0x7CA4 sets $FFCF88 to $17 or $11, positions
; A2 in the local resource at $237400, sets D5 to $C510, then calls here.
; This routine performs two word-transfer passes from (A2)+ to the VDP data
; port. Each pass reloads its DBRA count from $FFCF88, prepares the VDP via
; preserved helper +0x4016, and advances D5 by $80 before returning. The
; caller's count and row-width values correspond, but the resource layout
; and VDP address semantics remain unnamed. Local use by the matched menu
; renderer and full-corpus uniqueness support inferred game-specific
; ownership. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff7d22

vdp_control_prepare    equ     $00ff4016
vdp_word_count         equ     $00ffcf88
vdp_data_port          equ     $00c00000

srun_a_selection_row_vdp_pattern_writer_7d22:
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  vdp_word_count.l,d7
.first_transfer:
        move.w  (a2)+,vdp_data_port.l
        dbra    d7,.first_transfer
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        ori.w   #$0700,sr
        bsr.w   vdp_control_prepare
        move.w  vdp_word_count.l,d7
.second_transfer:
        move.w  (a2)+,vdp_data_port.l
        dbra    d7,.second_transfer
        andi.w  #$f8ff,sr
        addi.w  #$0080,d5
        rts

srun_a_selection_row_vdp_pattern_writer_7d22_end:
        ifne    srun_a_selection_row_vdp_pattern_writer_7d22_end-$00ff7d64
        fail    "SRUN_A selection-row VDP writer size/layout changed"
        endif
