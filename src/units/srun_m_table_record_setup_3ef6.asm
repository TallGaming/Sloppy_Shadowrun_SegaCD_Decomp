; Shadowrun Sega CD -- SRUN_M.PRG table record setup at +0x3EF6
;
; Canonical [0x3EF6,0x3F7C), runtime $00FF3EF6-$00FF3F7C. This is validated
; entry four of the 13-entry pointer table at +0x3414, dispatched through
; indexed JMP paths at +0x22FA and +0x2308. It points A1 at the adjacent
; record at +0x3F7C and calls preserved lookup helper +0x5232. Carry set
; returns. On success it copies D0 to A1+$34 and A1+$30, rebases D0 by
; subtracting $00210000 and adding $00090000, and stores the result at
; $FFC3A6. It sets $FFC414/$FFC415, writes the local record constants at
; offsets +$1E,+$20,+$3C,+$26,+$0E,+$16,+$2A,+$06, writes $000E to $FFC938,
; then passes the record in A0 to preserved helper +0x4038 and returns. The
; table slot and local record/state flow support inferred game-specific
; ownership without assigning field meanings. Record data and helper bodies
; remain outside this source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff3ef6

record_field_base       equ     $00ff3f7c
record_lookup_helper    equ     $00ff5232
record_setup_helper     equ     $00ff4038
record_address_field    equ     $00ffc3a6
record_status_flag_0    equ     $00ffc414
record_status_flag_1    equ     $00ffc415
record_record_count     equ     $00ffc938

srun_m_table_record_setup_3ef6:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_setup_found
        rts

srun_m_table_record_setup_found:
        move.l  d0,$34(a1)
        move.l  d0,$30(a1)
        subi.l  #$00210000,d0
        addi.l  #$00090000,d0
        move.l  d0,record_address_field.l
        move.b  #$ff,record_status_flag_0.l
        move.b  #$ff,record_status_flag_1.l
        move.w  #$e00c,$1e(a1)
        move.w  #$0330,$20(a1)
        move.l  #$00224000,$3c(a1)
        move.w  #$000e,record_record_count.l
        move.w  #$000b,$26(a1)
        move.l  #$ff400000,$0e(a1)
        move.l  #$00004000,$16(a1)
        move.w  #$0040,$2a(a1)
        move.b  #$01,$06(a1)
        movem.l a0,-(sp)
        movea.l a1,a0
        bsr.w   record_setup_helper
        movem.l (sp)+,a0
        rts

srun_m_table_record_setup_3ef6_end:
        ifne    srun_m_table_record_setup_3ef6_end-$00ff3f7c
        fail    "SRUN_M table record setup size/layout changed"
        endif
