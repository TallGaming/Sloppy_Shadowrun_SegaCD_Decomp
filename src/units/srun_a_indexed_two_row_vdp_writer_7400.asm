; Shadowrun Sega CD -- SRUN_A.P indexed two-row VDP writer at +0x7400
;
; Canonical [0x7400,0x7460), 96 bytes / 25 M68000 instructions.
; D0 selects a word offset from the caller's A3 table. A pointer at offset
; $B8 in the structure referenced by $FFCE86 supplies the resource base.
; The selected resource contains two consecutive rows of six words. Each
; word is increased by $2091 before writing to the VDP data port. Preserved
; helper +0x4016 sets up each transfer using D5; D5 advances by $80 per row.
; The routine sets interrupt-mask bits before each row and clears them
; afterwards, as encoded in the original; it does not save the prior SR.
;
; Calls at +0x73A0/+0x73AA are in callback +0x7342, registered at +0x7322
; through preserved +0x314E. That callback reads two bytes from each of
; four $40-byte records at $FFC238 and supplies local offset table +0x7460.
; This local callback/state/resource path supports inferred game-specific
; ownership. Ghidra has no enclosing caller body for those two call sites;
; the broader root, field/resource/display meanings and runtime are unknown.
; Helper bodies and the adjacent offset table remain preserved.
;
; Exact bytes and complete aligned signature each occur once across the
; 46 inventory-hash-verified executable-bearing files. Explicit index zero
; displacements, absolute long addresses and branch widths retain encodings.

        org     $00ff7400

resource_structure      equ     $00ffce86
resource_pointer_offset equ     $00b8
row_words_minus_one     equ     $0005
word_bias               equ     $2091
row_command_stride      equ     $0080
vdp_data_port           equ     $00c00000
existing_transfer_setup equ     $00ff4016

srun_a_indexed_two_row_vdp_writer_7400:
        lsl.w   #1,d0
        move.w  $00(a3,d0.w),d1
        movea.l resource_structure.l,a4
        move.w  #resource_pointer_offset,d4
        movea.l $00(a4,d4.w),a4
        adda.w  d1,a4
        move.w  #row_words_minus_one,d4
        ori.w   #$0700,sr
        bsr.w   existing_transfer_setup

srun_a_indexed_two_row_vdp_writer_first_row:
        move.w  (a4)+,d1
        addi.w  #word_bias,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,srun_a_indexed_two_row_vdp_writer_first_row
        andi.w  #$f8ff,sr
        addi.w  #row_command_stride,d5
        move.w  #row_words_minus_one,d4
        ori.w   #$0700,sr
        bsr.w   existing_transfer_setup

srun_a_indexed_two_row_vdp_writer_second_row:
        move.w  (a4)+,d1
        addi.w  #word_bias,d1
        move.w  d1,vdp_data_port.l
        dbra    d4,srun_a_indexed_two_row_vdp_writer_second_row
        andi.w  #$f8ff,sr
        addi.w  #row_command_stride,d5
        rts

srun_a_indexed_two_row_vdp_writer_7400_end:
        ifne    srun_a_indexed_two_row_vdp_writer_7400_end-$00ff7460
        fail    "SRUN_A indexed two-row VDP writer size/layout changed"
        endif
