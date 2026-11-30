; Shadowrun Sega CD -- SRUN_M.PRG table record dispatcher at +0x4C90
;
; Canonical [0x4C90,0x4CE6), runtime $00FF4C90-$00FF4CE6. This is validated
; entry nine of the 13-entry pointer table at +0x3414, dispatched through
; indexed JMP paths at +0x22FA and +0x2308. It points A1 at the adjacent
; record at +0x4CE6 and calls preserved helper +0x5232. Carry set returns.
; On success it sets $FFC415/$FFCEB0, writes $0140 at A1+$26, passes the
; record in A0 to preserved helper +0x4D24, restores A0, sets bits zero and
; one at $FFC3EB, writes $0002 to $FFC44A, forms A2=$FFCE8E+$360, clears D0's
; low byte and calls preserved helper +0x5DCA. The table slot and local
; record/state flow support inferred game-specific ownership; field meanings
; remain unnamed. The record and helper bodies remain outside this source.
; Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff4c90

record_field_base       equ     $00ff4ce6
record_lookup_helper    equ     $00ff5232
record_status_flag      equ     $00ffc415
record_ready_flag       equ     $00ffceb0
record_update_byte      equ     $00ffc3eb
record_mode_word        equ     $00ffc44a
record_dispatch_base    equ     $00ffce8e
record_update_helper    equ     $00ff4d24
record_dispatch_helper  equ     $00ff5dca

srun_m_table_record_dispatch_4c90:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_dispatch_found
        rts

srun_m_table_record_dispatch_found:
        move.b  #$ff,record_status_flag.l
        move.b  #$ff,record_ready_flag.l
        move.w  #$0140,$26(a1)
        movem.l a0,-(sp)
        movea.l a1,a0
        bsr.w   record_update_helper
        movem.l (sp)+,a0
        ori.b   #$03,record_update_byte.l
        move.w  #$0002,record_mode_word.l
        movea.l record_dispatch_base.l,a2
        adda.l  #$00000360,a2
        clr.b   d0
        bsr.w   record_dispatch_helper
        rts

srun_m_table_record_dispatch_4c90_end:
        ifne    srun_m_table_record_dispatch_4c90_end-$00ff4ce6
        fail    "SRUN_M table record dispatcher size/layout changed"
        endif
