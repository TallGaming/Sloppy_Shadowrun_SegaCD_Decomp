; Shadowrun Sega CD -- SRUN_S.PRG table status sequence at +0x0AD6
;
; Canonical [0x0AD6,0x0B38), runtime $00010AD6-$00010B38 (98 bytes).
; This is entry 9/10 in the validated runtime-address table at file +0x0A0E.
; The handler calls preserved Sub-CPU helper $00005F16 with selectors 0, 2,
; and (on a carry-set second result) 1, using local descriptors +0x0B52 and
; +0x0B38 and data +0x1192. It writes status word $0008005E as 1 when the
; first call reports carry, 0 when the second call clears carry, and 2 or 3
; according to whether the third call returns D0 below $0048. This distinct
; table-dispatched multi-step status path, local descriptors and data support
; inferred game-specific ownership. The helper and downstream status consumer
; remain outside this unit; status meaning and runtime behavior are unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00010ad6

srun_s_status_sequence_helper       equ     $00005f16
srun_s_status_sequence_descriptor_a equ     $00010b52
srun_s_status_sequence_descriptor_b equ     $00010b38
srun_s_status_sequence_data         equ     $00011192
srun_s_status_sequence_output       equ     $0008005e

srun_s_table_status_sequence_0ad6:
        move.w  #$0000,d0
        lea.l   srun_s_status_sequence_descriptor_a.l,a0
        lea.l   srun_s_status_sequence_data.l,a1
        jsr     srun_s_status_sequence_helper.w
        bcc.s   srun_s_status_sequence_first_ready
        move.w  #$0001,srun_s_status_sequence_output.l
        rts

srun_s_status_sequence_first_ready:
        move.w  #$0002,d0
        lea.l   srun_s_status_sequence_descriptor_b.l,a0
        jsr     srun_s_status_sequence_helper.w
        bcc.s   srun_s_status_sequence_success
        move.w  #$0001,d0
        lea.l   srun_s_status_sequence_data.l,a1
        jsr     srun_s_status_sequence_helper.w
        cmpi.w  #$0048,d0
        bcc.s   srun_s_status_sequence_result_three
        move.w  #$0002,srun_s_status_sequence_output.l
        rts

srun_s_status_sequence_result_three:
        move.w  #$0003,srun_s_status_sequence_output.l
        rts

srun_s_status_sequence_success:
        move.w  #$0000,srun_s_status_sequence_output.l
        rts

srun_s_table_status_sequence_0ad6_end:
        ifne    srun_s_table_status_sequence_0ad6_end-$00010b38
        fail    "SRUN_S table status sequence size/layout changed"
        endif
