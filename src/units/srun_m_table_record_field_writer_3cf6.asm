; Shadowrun Sega CD -- SRUN_M.PRG table-dispatched record field writer at +0x3CF6
;
; Canonical [0x3CF6,0x3D28), runtime $00FF3CF6-$00FF3D28. This is entry zero
; of the validated 13-entry pointer table at +0x3414. Indexed dispatch paths
; at +0x22FA and +0x2308 load a target from that table and jump through A2.
; The routine points A1 at the local record at +0x3D38, calls preserved helper
; +0x5232, and returns unchanged when that helper sets carry. On success it
; scales the helper's D0 result by eight and copies three words from the local
; data table at +0x3D28 into record offsets +$0A,+$0E,+$08, sets byte +$06 to
; $80, and writes $FF to $FFCEB0. The table dispatch, local data and overlay
; state updates support inferred game-specific ownership. Data fields and
; helper semantics remain unassigned; the table and helper body stay outside
; this source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff3cf6

record_field_base       equ     $00ff3d38
record_word_table       equ     $00ff3d28
record_lookup_helper    equ     $00ff5232
record_status_byte      equ     $00ffceb0

srun_m_table_record_field_writer_3cf6:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_field_writer_success
        rts

srun_m_table_record_field_writer_success:
        lsl.w   #$03,d0
        move.w  record_word_table(pc,d0.w),$0a(a1)
        move.w  record_word_table+$02(pc,d0.w),$0e(a1)
        move.w  record_word_table+$04(pc,d0.w),$08(a1)
        move.b  #$80,$06(a1)
        move.b  #$ff,record_status_byte.l
        rts

srun_m_table_record_field_writer_3cf6_end:
        ifne    srun_m_table_record_field_writer_3cf6_end-$00ff3d28
        fail    "SRUN_M table record field writer size/layout changed"
        endif
