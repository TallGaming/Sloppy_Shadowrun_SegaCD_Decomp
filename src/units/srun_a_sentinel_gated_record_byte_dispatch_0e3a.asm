; Shadowrun Sega CD -- SRUN_A.P sentinel-gated record-byte dispatch at +0x0E3A
;
; Canonical [0x0E3A,0x0E68), runtime $00FF0E3A-$00FF0E68. The routine calls
; matched +0x0E68 to populate the eight-byte buffer at $FFCF9A, then scans
; its eight byte positions. For each byte other than $FF it calls local
; handler +0x0EB0; D1 is the slot index, and D1/D4/A2 are saved across the
; handler call. The loop advances across all eight positions, including
; $FF-marked slots. Ghidra identifies the incoming tail branch from +0x2DCA.
; That caller is reached by pointer table +0x1AC6 and prepares the local
; callback state before branching here. This supports inferred game-specific
; ownership; byte meanings and runtime behavior remain unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff0e3a

record_buffer_loader equ $00ff0e68
record_byte_handler  equ $00ff0eb0
record_byte_buffer   equ $00ffcf9a

srun_a_sentinel_gated_record_byte_dispatch_0e3a:
        bsr.w   record_buffer_loader
        lea     record_byte_buffer,a2
        move.w  #$0007,d4
        clr.w   d1

.scan_slot:
        clr.w   d0
        move.b  (a2)+,d0
        cmpi.b  #$ff,d0
        beq.s   .advance_slot
        movem.l d1/d4/a2,-(sp)
        bsr.w   record_byte_handler
        movem.l (sp)+,d1/d4/a2

.advance_slot:
        addq.w  #$0001,d1
        dbra    d4,.scan_slot
        rts

srun_a_sentinel_gated_record_byte_dispatch_0e3a_end:
        ifne    srun_a_sentinel_gated_record_byte_dispatch_0e3a_end-$00ff0e68
        fail    "SRUN_A sentinel-gated record-byte dispatch size/layout changed"
        endif
