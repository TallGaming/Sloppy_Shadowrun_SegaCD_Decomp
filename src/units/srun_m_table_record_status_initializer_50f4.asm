; Shadowrun Sega CD -- SRUN_M.PRG table record status initializer at +0x50F4
;
; Canonical [0x50F4,0x5132), runtime $00FF50F4-$00FF5132. This is validated
; entry eleven of the 13-entry pointer table at +0x3414, dispatched through
; indexed JMP paths at +0x22FA and +0x2308. It points A1 at the adjacent
; record at +0x5132 and calls preserved helper +0x5232. Carry set returns.
; On success the handler sets $FFC414/$FFC415 to $FF, writes $00B8/$00F8/
; $0401 at record offsets +$0A/+$0E/+$08, sets byte +$06 to $80, clears
; $FFCED4 and returns. The table slot, local record and state updates support
; inferred game-specific ownership without assigning field meanings. Record
; data and helper body remain outside this source; runtime is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff50f4

record_field_base       equ     $00ff5132
record_lookup_helper    equ     $00ff5232
record_status_flag_0    equ     $00ffc414
record_status_flag_1    equ     $00ffc415
record_selection_word   equ     $00ffced4

srun_m_table_record_status_initializer_50f4:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_status_initializer_found
        rts

srun_m_table_record_status_initializer_found:
        move.b  #$ff,record_status_flag_0.l
        move.b  #$ff,record_status_flag_1.l
        move.w  #$00b8,$0a(a1)
        move.w  #$00f8,$0e(a1)
        move.w  #$0401,$08(a1)
        move.b  #$80,$06(a1)
        clr.w   record_selection_word.l
        rts

srun_m_table_record_status_initializer_50f4_end:
        ifne    srun_m_table_record_status_initializer_50f4_end-$00ff5132
        fail    "SRUN_M table record status initializer size/layout changed"
        endif
