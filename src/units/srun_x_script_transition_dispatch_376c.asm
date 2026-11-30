; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X script transition dispatcher
;
; Canonical identity: SRUN_X.P [0x376C, 0x378C), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF376C-$FF378C
; Entry evidence:     absolute callback pointer at file offset 0x3D9E in the
;                     state stream initialized at +0x34E0 to $FF3D6E. The local
;                     dispatcher at +0x34EE loads a longword from that cursor
;                     and jumps through it; this stream contains this address.
;
; The routine consumes and stores the next callback cursor, waits for status
; bit 0 at $A1200F to clear, then calls local state helpers at +0x378C and
; +0x2498. It returns while byte $2D(A0) is nonzero; otherwise it resumes the
; callback stream through +0x34EE. The stream's event meanings are unknown.

        org     $00ff376c

script_stream_dispatch_00ff34ee equ $00ff34ee
mailbox_status_wait_00ff322a  equ $00ff322a
script_state_prepare_00ff378c equ $00ff378c
state_return_gate_00ff2498    equ $00ff2498

srun_x_script_transition_dispatch:
        movea.l (a1)+,a2
        move.l  a1,$3c(a0)
        bsr.w   mailbox_status_wait_00ff322a
        bsr.w   script_state_prepare_00ff378c
        bsr.w   state_return_gate_00ff2498
        tst.b   $2d(a0)
        beq.b   .dispatch_next
        rts
.dispatch_next:
        jmp     script_stream_dispatch_00ff34ee

srun_x_script_transition_dispatch_end:
        ifne    srun_x_script_transition_dispatch_end-$00ff378c
        fail    "SRUN_X script transition dispatcher size/layout changed"
        endif
