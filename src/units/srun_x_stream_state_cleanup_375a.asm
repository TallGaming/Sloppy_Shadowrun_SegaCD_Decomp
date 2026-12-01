; Shadowrun Sega CD -- SRUN_X.P stream-state cleanup at +0x375A
;
; Canonical [0x375A,0x376C), 18 bytes / four M68000 instructions.
; Main-CPU overlay base $FF0000. Call preserved helper +0x2456, clear
; bytes $FFCEB0 and $FFC414, and return. The helper and flag meanings are
; not assigned beyond these observed operations.
;
; Stream slots +0x3DCE/+0x3DFA/+0x3E26 contain $FF375A. Maintained setup
; +0x3494 initializes the local stream to +0x3D6E, and preserved dispatcher
; +0x34EE fetches and jumps through its callback entries. Adjacent maintained
; +0x374E/+0x376C handlers use the same record/cursor protocol. This local
; stream/state path supports inferred game-specific ownership. Event meanings
; remain unknown; runtime is unobserved. Helper, dispatcher and stream bytes stay
; preserved. Exact bytes and complete aligned signature each occur once
; across 46 hash-verified executables; explicit long operands retain encoding.

        org     $00ff375a

existing_helper_2456    equ     $00ff2456
state_byte_ceb0         equ     $00ffceb0
state_byte_c414         equ     $00ffc414

srun_x_stream_state_cleanup_375a:
        bsr.w   existing_helper_2456
        clr.b   state_byte_ceb0.l
        clr.b   state_byte_c414.l
        rts

srun_x_stream_state_cleanup_375a_end:
        ifne    srun_x_stream_state_cleanup_375a_end-$00ff376c
        fail    "SRUN_X stream-state cleanup size/layout changed"
        endif
