; Shadowrun Sega CD -- SRUN_M.PRG table record initializer at +0x47C0
;
; Canonical [0x47C0,0x47FE), runtime $00FF47C0-$00FF47FE. This is validated
; entry eight of the 13-entry pointer table at +0x3414, reached by the local
; indexed JMP paths at +0x22FA and +0x2308. It points A1 at the adjacent
; record at +0x47FE and calls preserved lookup helper +0x5232. Carry set
; returns immediately. On success it writes $0100/$00B0/$0202 to record
; offsets +$0A/+$0E/+$08, writes $0001 at +$22, sets byte +$06 to $80, and
; sets $FFCEB0 and $FFC415 to $FF before returning. The indirect table slot,
; local record and state updates support inferred game-specific ownership.
; Field meanings and helper semantics remain unnamed; record data and helper
; body stay outside this source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff47c0

record_field_base       equ     $00ff47fe
record_lookup_helper    equ     $00ff5232
record_status_byte      equ     $00ffceb0
record_ready_flag       equ     $00ffc415

srun_m_table_record_initializer_47c0:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_initializer_found
        rts

srun_m_table_record_initializer_found:
        move.w  #$0100,$0a(a1)
        move.w  #$00b0,$0e(a1)
        move.w  #$0202,$08(a1)
        move.w  #$0001,$22(a1)
        move.b  #$80,$06(a1)
        move.b  #$ff,record_status_byte.l
        move.b  #$ff,record_ready_flag.l
        rts

srun_m_table_record_initializer_47c0_end:
        ifne    srun_m_table_record_initializer_47c0_end-$00ff47fe
        fail    "SRUN_M table record initializer size/layout changed"
        endif
