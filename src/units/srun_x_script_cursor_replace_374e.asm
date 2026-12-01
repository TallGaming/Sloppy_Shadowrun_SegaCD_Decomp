; Shadowrun Sega CD -- SRUN_X.P script-cursor replacement at +0x374E
;
; Canonical CFG [0x374E,0x375A), 12 bytes / three M68000 instructions.
; Main-CPU overlay base $FF0000. Read the longword argument at A1, replace
; the saved cursor at A0+$3C, then tail-jump to preserved dispatcher +0x34EE.
; The dispatcher fetches the next callback from that cursor and jumps to it.
;
; Four stream slots +0x3DA6/+0x3DD2/+0x3DFE/+0x3E2A contain $FF374E.
; Maintained setup +0x3494 initializes the stream to +0x3D6E; maintained
; +0x3628/+0x376C handlers use the same cursor and dispatcher. This local
; stream/record path supports inferred game-specific ownership. Stream event
; meanings and runtime remain unknown. Ghidra also attributes shared range
; [0x34EE,0x34FA) to this entry; the workflow's CFG terminates at JMP, so
; that common dispatcher range remains outside this unit and preserved.
; Bytes and the complete three-instruction signature each occur once across
; 46 inventory-hash-verified executables. The explicit long JMP address
; retains the canonical encoding; all stream data remains preserved.

        org     $00ff374e

stream_cursor_offset    equ     $003c
existing_stream_dispatch equ    $00ff34ee

srun_x_script_cursor_replace_374e:
        movea.l (a1),a2
        move.l  a2,stream_cursor_offset(a0)
        jmp     existing_stream_dispatch.l

srun_x_script_cursor_replace_374e_end:
        ifne    srun_x_script_cursor_replace_374e_end-$00ff375a
        fail    "SRUN_X script-cursor replacement size/layout changed"
        endif
