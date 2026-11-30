; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X selected-record dispatcher
;
; Canonical identity: SRUN_X.P [0x3866, 0x3882), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF3866-$FF3882
; Entry evidence:     direct BSR.W callers at +0x35C6, +0x364A, +0x38C6 and
;                     +0x38EC. These sites use the helper within local
;                     mailbox, record-building and menu paths.
;
; The helper selects a 32-byte row at $FFCE8E using the byte index at $FFCE7B,
; sets D0 to operation 0, and dispatches through the local routine at +0x2F2E.
; The row and operation semantics remain unverified.

        org     $00ff3866

selected_record_index_00ffce7b equ $00ffce7b
selected_record_table_00ffce8e equ $00ffce8e
record_row_shift                equ 5
record_dispatch_kind            equ 0
record_dispatch_00ff2f2e        equ $00ff2f2e

srun_x_selected_record_dispatch:
        clr.w   d0
        move.b  (selected_record_index_00ffce7b).l,d0
        lsl.w   #record_row_shift,d0
        movea.l (selected_record_table_00ffce8e).l,a2
        adda.w  d0,a2
        move.b  #record_dispatch_kind,d0
        bsr.w   record_dispatch_00ff2f2e
        rts

srun_x_selected_record_dispatch_end:
        ifne    srun_x_selected_record_dispatch_end-$00ff3882
        fail    "SRUN_X selected-record dispatcher size/layout changed"
        endif
