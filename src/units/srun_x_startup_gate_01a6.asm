; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X.P startup gate service
;
; Canonical identity: SRUN_X.P [0x01A6, 0x01C4), LBA 4672
; Runtime range:      $00FF01A6-$00FF01C4 (overlay load base $00FF0000)
; Entry evidence:      the startup path calls it at $00FF0030. The following
;                      word at $00FF01C4 is a separate shared Word-RAM clear.
;
; The service raises the interrupt mask to level 7, publishes $FF at the
; Sub-CPU status byte $FFC3D2, calls the engine entries at $FF290E and
; $FF4406, then restores the incoming mask with ANDI.W #$F8FF. The first call
; at $FF22EE and the two callees' meanings remain unverified.

        org     $00ff01a6

sub_entry_ff22ee        equ     $00ff22ee
sub_entry_ff290e        equ     $00ff290e
sub_entry_ff4406        equ     $00ff4406
sub_status_c3d2         equ     $00ffc3d2
interrupt_mask_7        equ     $0700
interrupt_mask_clear    equ     $f8ff
status_value            equ     $ff

startup_gate_service:
        bsr.w   sub_entry_ff22ee
        ori.w   #interrupt_mask_7,sr
        move.b  #status_value,(sub_status_c3d2).l
        bsr.w   sub_entry_ff290e
        bsr.w   sub_entry_ff4406
        andi.w  #interrupt_mask_clear,sr
        rts

startup_gate_service_end:
        ifne    startup_gate_service_end-$00ff01c4
        fail    "SRUN_X startup gate service size/layout changed"
        endif
