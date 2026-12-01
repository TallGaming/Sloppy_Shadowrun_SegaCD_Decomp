; Shadowrun Sega CD -- SRUN_X.P record mailbox-pointer setup at +0x427E
;
; Canonical [0x427E,0x42B2), 52 bytes / nine M68000 instructions.
; Main-CPU overlay base $FF0000. Wait while bit 0 of $A1200F is set.
; Translate the longword at A0+$30 by subtracting $200200 and adding
; $0C0200, publish it at $200016, and set bit 2 at $200000. Set the record
; cursor at +$3C to $210000 and tail-branch to preserved entry +0x3236.
; Keep the SUBI/ADDI pair and their widths as originally encoded.
;
; Calls +0x3FC2/+0x4194 are external; the third Ghidra XREF is the polling
; loop's own branch. Maintained +0x3F76 creates the record, supplies its
; $200200-based input pointer, and calls this helper before a local snapshot
; transfer. That script/queue/record/mailbox path supports inferred game-
; specific ownership. The translation's address-domain/banking meaning,
; mailbox/field/helper meanings and runtime remain unknown. The other caller,
; preserved helper bodies and all unrelated data remain unchanged.
; Bytes and complete aligned signature each occur once across 46 verified
; executables. The tail target is an independently cataloged entry.

        org     $00ff427e

mailbox_status          equ     $00a1200f
record_input_offset     equ     $0030
pointer_source_base     equ     $00200200
pointer_mailbox_base    equ     $000c0200
mailbox_pointer         equ     $00200016
mailbox_control         equ     $00200000
record_cursor_offset    equ     $003c
record_output_cursor    equ     $00210000
existing_tail_3236      equ     $00ff3236

srun_x_record_mailbox_pointer_setup_427e:
        btst.b  #0,mailbox_status.l
        bne.b   srun_x_record_mailbox_pointer_setup_427e
        move.l  record_input_offset(a0),d0
        subi.l  #pointer_source_base,d0
        addi.l  #pointer_mailbox_base,d0
        move.l  d0,mailbox_pointer.l
        bset.b  #2,mailbox_control.l
        move.l  #record_output_cursor,record_cursor_offset(a0)
        bra.w   existing_tail_3236

srun_x_record_mailbox_pointer_setup_427e_end:
        ifne    srun_x_record_mailbox_pointer_setup_427e_end-$00ff42b2
        fail    "SRUN_X record mailbox-pointer setup size/layout changed"
        endif
