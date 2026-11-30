; Shadowrun Sega CD -- SRUN_M.PRG table record value initializer at +0x4D44
;
; Canonical [0x4D44,0x4D86), runtime $00FF4D44-$00FF4D86. This is validated
; entry twelve of the 13-entry pointer table at +0x3414, reached by the
; indexed JMP paths at +0x22FA and +0x2308. It points A1 at the adjacent
; record at +0x4D86 and calls preserved lookup helper +0x5232. Carry set
; returns immediately. On success it sets $FFC415/$FFC414 to $FF, writes
; $00D8/$0120/$0300 at record offsets +$0A/+$0E/+$08, sets byte +$06 to $80,
; stores $0100 at +$22 and stores the current D0 value at +$26. The pointer
; slot, local record and state writes support inferred game-specific
; ownership; field meanings remain unnamed. Record data and helper body stay
; outside this source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff4d44

record_field_base       equ     $00ff4d86
record_lookup_helper    equ     $00ff5232
record_ready_flag       equ     $00ffc415
record_status_flag      equ     $00ffc414

srun_m_table_record_value_initializer_4d44:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_value_initializer_found
        rts

srun_m_table_record_value_initializer_found:
        move.b  #$ff,record_ready_flag.l
        move.b  #$ff,record_status_flag.l
        move.w  #$00d8,$0a(a1)
        move.w  #$0120,$0e(a1)
        move.w  #$0300,$08(a1)
        move.b  #$80,$06(a1)
        move.w  #$0100,$22(a1)
        move.w  d0,$26(a1)
        rts

srun_m_table_record_value_initializer_4d44_end:
        ifne    srun_m_table_record_value_initializer_4d44_end-$00ff4d86
        fail    "SRUN_M table record value initializer size/layout changed"
        endif
