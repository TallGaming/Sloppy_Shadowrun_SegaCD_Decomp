; Shadowrun Sega CD -- SRUN_A.P record-transfer parameter setup at +0x0E8C
;
; Reads words from the current A1 descriptor at +$48 and +$4A. Each is
; scaled by 0x200; the second selects an address from $224000 and the first
; becomes an offset from $8000. D1 is then set to $0100 before tail-branching
; to preserved helper +0x3536. The caller-specific record meaning and the
; helper's full behavior remain unclaimed. Runtime behavior is unobserved.
        org     $00ff0e8c

record_data_window equ $00224000
record_transfer_helper equ $00ff3536

srun_a_record_transfer_setup_0e8c:
        move.w  $4a(a1),d1
        move.w  $48(a1),d0
        lsl.w   #8,d1
        lsl.w   #1,d1
        lea.l   record_data_window.l,a1
        adda.w  d1,a1
        lsl.w   #4,d0
        lsl.w   #5,d0
        addi.w  #$8000,d0
        move.w  #$0100,d1
        bra.w   record_transfer_helper

srun_a_record_transfer_setup_0e8c_end:
        ifne    srun_a_record_transfer_setup_0e8c_end-$00ff0eb0
        fail    "SRUN_A record-transfer setup size/layout changed"
        endif
