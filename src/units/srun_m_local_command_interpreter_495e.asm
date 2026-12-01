; Shadowrun Sega CD -- SRUN_M.PRG local command interpreter at +0x495E
;
; Canonical [0x495E,0x4A5C), 254 bytes / 69 M68000 instructions.
; A0+$2A indexes longwords in preserved table +0x4BB0. Their upper word
; selects commands 0-5; their lower word supplies a counter, table index,
; delay, jump index or data offset. Other upper words leave the longword
; in A1 for preserved helper +0x561A, with D0=$6C20 and D1=$0770.
; A0+$20 is a call-count delay and A0+$1E is a loop counter. No frame
; duration, resource meaning or rendered output is inferred from the values.
;
; The sole external BSR is callback entry +0x47FE, registered by setup
; +0x47C0 through preserved +0x5232. Five other Ghidra XREFs are this
; routine's own backedges. The local callback, command table +0x4BB0,
; descriptor table +0x4C60 and overlay data pointer $FFCE8E support inferred
; game-specific ownership. Wider root, field/helper/data meanings and
; runtime remain unknown. All tables and helper bodies remain preserved.
; Explicit branch widths, word/long address arithmetic and one-register
; MOVEM retain the canonical encodings. Exact bytes and the complete aligned
; signature each occur once across 46 inventory-hash-verified executables.

        org     $00ff495e

delay_word_offset       equ     $0020
loop_word_offset        equ     $001e
command_index_offset    equ     $002a
existing_command_table  equ     $00ff4bb0
existing_descriptor_table equ   $00ff4c60
callback_state_byte     equ     $00ffceb0
overlay_data_pointer    equ     $00ffce8e
existing_transfer_561a  equ     $00ff561a
existing_helper_5dca    equ     $00ff5dca
transfer_argument_d0    equ     $6c20
transfer_argument_d1    equ     $0770

srun_m_local_command_interpreter_495e:
        tst.w   delay_word_offset(a0)
        beq.b   srun_m_local_command_interpreter_fetch
        subq.w  #1,delay_word_offset(a0)
        beq.b   srun_m_local_command_interpreter_fetch
        rts

srun_m_local_command_interpreter_fetch:
        move.w  command_index_offset(a0),d0
        lea.l   existing_command_table.l,a2
        lsl.w   #2,d0
        movea.l $00(a2,d0.w),a1
        move.l  a1,d0
        move.l  d0,d1
        swap    d1
        cmpi.w  #0,d1
        beq.w   srun_m_local_command_interpreter_restart
        cmpi.w  #1,d1
        beq.w   srun_m_local_command_interpreter_set_loop
        cmpi.w  #2,d1
        beq.w   srun_m_local_command_interpreter_loop
        cmpi.w  #3,d1
        beq.w   srun_m_local_command_interpreter_descriptor
        cmpi.w  #4,d1
        beq.w   srun_m_local_command_interpreter_delay
        cmpi.w  #5,d1
        beq.w   srun_m_local_command_interpreter_data_offset
        bra.w   srun_m_local_command_interpreter_transfer

srun_m_local_command_interpreter_set_loop:
        move.w  d0,loop_word_offset(a0)
        addq.w  #1,command_index_offset(a0)
        bra.b   srun_m_local_command_interpreter_495e

srun_m_local_command_interpreter_loop:
        subq.w  #1,loop_word_offset(a0)
        beq.b   srun_m_local_command_interpreter_loop_finished
        move.w  d0,command_index_offset(a0)
        bra.b   srun_m_local_command_interpreter_495e

srun_m_local_command_interpreter_loop_finished:
        addq.w  #1,command_index_offset(a0)
        bra.b   srun_m_local_command_interpreter_495e

; Descriptor entries are a pointer and a longword offset. Preserve the
; offset across the existing transfer call, then conditionally submit it.
srun_m_local_command_interpreter_descriptor:
        addq.w  #1,command_index_offset(a0)
        lsl.w   #3,d0
        lea.l   existing_descriptor_table.l,a2
        movea.l $00(a2,d0.w),a1
        move.l  $04(a2,d0.w),d2
        move.w  #transfer_argument_d0,d0
        move.w  #transfer_argument_d1,d1
        movem.l d2,-(sp)
        bsr.w   existing_transfer_561a
        movem.l (sp)+,d2
        cmpi.b  #1,callback_state_byte.l
        beq.b   srun_m_local_command_interpreter_descriptor_done
        movea.l overlay_data_pointer.l,a2
        adda.l  d2,a2
        move.b  #1,d0
        bsr.w   existing_helper_5dca

srun_m_local_command_interpreter_descriptor_done:
        rts

srun_m_local_command_interpreter_delay:
        move.w  d0,delay_word_offset(a0)
        addq.w  #1,command_index_offset(a0)
        rts

; This path uses the sign-extended word offset, unlike the descriptor's
; longword offset. Keep ADDA.W and the ordering of the byte argument write.
srun_m_local_command_interpreter_data_offset:
        addq.w  #1,command_index_offset(a0)
        cmpi.b  #1,callback_state_byte.l
        beq.b   srun_m_local_command_interpreter_data_done
        movea.l overlay_data_pointer.l,a2
        adda.w  d0,a2
        move.b  #1,d0
        bsr.w   existing_helper_5dca

srun_m_local_command_interpreter_data_done:
        bra.w   srun_m_local_command_interpreter_495e

srun_m_local_command_interpreter_restart:
        clr.w   command_index_offset(a0)
        bra.w   srun_m_local_command_interpreter_495e

srun_m_local_command_interpreter_transfer:
        addq.w  #1,command_index_offset(a0)
        move.w  #transfer_argument_d0,d0
        move.w  #transfer_argument_d1,d1
        bsr.w   existing_transfer_561a
        rts

srun_m_local_command_interpreter_495e_end:
        ifne    srun_m_local_command_interpreter_495e_end-$00ff4a5c
        fail    "SRUN_M local command interpreter size/layout changed"
        endif
