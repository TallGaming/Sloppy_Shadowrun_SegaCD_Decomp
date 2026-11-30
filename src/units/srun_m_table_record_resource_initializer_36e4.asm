; Shadowrun Sega CD -- SRUN_M.PRG table record resource initializer at +0x36E4
;
; Canonical [0x36E4,0x371E), runtime $00FF36E4-$00FF371E. This is entry one
; of the validated 13-entry pointer table at +0x3414, dispatched by the
; indexed JMP paths at +0x22FA and +0x2308. The handler points A1 at the local
; record at +0x371E and calls preserved lookup helper +0x5232. If carry is
; set it returns; otherwise it sets $FFC414/$FFC415 to $FF, writes $000F and
; $0012 into record offsets +$0A/+$0E, saves A0, passes the record in A0 to
; preserved helper +0x3B2C, restores A0 and returns. The pointer-table slot,
; local record and state writes support inferred game-specific ownership.
; Field meanings and helper semantics remain unassigned; record data and
; helper bodies stay outside this source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff36e4

record_field_base       equ     $00ff371e
record_lookup_helper    equ     $00ff5232
record_transfer_helper  equ     $00ff3b2c
record_state_flag_0     equ     $00ffc414
record_state_flag_1     equ     $00ffc415

srun_m_table_record_resource_initializer_36e4:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_resource_initializer_found
        rts

srun_m_table_record_resource_initializer_found:
        move.b  #$ff,record_state_flag_0.l
        move.b  #$ff,record_state_flag_1.l
        move.w  #$000f,$0a(a1)
        move.w  #$0012,$0e(a1)
        movem.l a0,-(sp)
        movea.l a1,a0
        bsr.w   record_transfer_helper
        movem.l (sp)+,a0
        rts

srun_m_table_record_resource_initializer_36e4_end:
        ifne    srun_m_table_record_resource_initializer_36e4_end-$00ff371e
        fail    "SRUN_M table record resource initializer size/layout changed"
        endif
