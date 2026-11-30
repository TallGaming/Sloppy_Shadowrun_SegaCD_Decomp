; Shadowrun Sega CD -- SRUN_M.PRG table record mode initializer at +0x409C
;
; Canonical [0x409C,0x4104), runtime $00FF409C-$00FF4104. This is validated
; entry five of the 13-entry pointer table at +0x3414, dispatched through
; indexed JMP paths at +0x22FA and +0x2308. It points A1 at the adjacent
; record at +0x4104 and calls preserved helper +0x5232. Carry set returns.
; On success it writes $C680 at A1+$1E and $0028 at A1+$28; writes $FF97 and
; $0069 to $FFC44E/$FFC446 and byte $69 to $FFC3EA; writes $FF97/$0069/$00014000
; into record offsets +$0A/+$0E/+$12; writes $0001 to $FFC44A; sets bit four
; at $FFC3E0; and sets $FFC414/$FFC415 to $FF. The table slot and local
; record/state flow support inferred game-specific ownership without assigning
; field meanings. Record data and helper body stay outside this source.
; Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff409c

record_field_base       equ     $00ff4104
record_lookup_helper    equ     $00ff5232
record_state_word_0     equ     $00ffc44e
record_state_word_1     equ     $00ffc446
record_state_byte       equ     $00ffc3ea
record_mode_word        equ     $00ffc44a
record_state_bits       equ     $00ffc3e0
record_status_flag_0    equ     $00ffc414
record_status_flag_1    equ     $00ffc415

srun_m_table_record_mode_initializer_409c:
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_record_mode_initializer_found
        rts

srun_m_table_record_mode_initializer_found:
        move.w  #$c680,$1e(a1)
        move.w  #$0028,$28(a1)
        move.w  #$ff97,record_state_word_0.l
        move.w  #$0069,record_state_word_1.l
        move.b  #$69,record_state_byte.l
        move.w  #$ff97,$0a(a1)
        move.w  #$0069,$0e(a1)
        move.l  #$00014000,$12(a1)
        move.w  #$0001,record_mode_word.l
        ori.b   #$10,record_state_bits.l
        move.b  #$ff,record_status_flag_0.l
        move.b  #$ff,record_status_flag_1.l
        rts

srun_m_table_record_mode_initializer_409c_end:
        ifne    srun_m_table_record_mode_initializer_409c_end-$00ff4104
        fail    "SRUN_M table record mode initializer size/layout changed"
        endif
