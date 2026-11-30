; Shadowrun Sega CD -- SRUN_M.PRG table pointer-record handler at +0x3E74
;
; Canonical [0x3E74,0x3ECA), runtime $00FF3E74-$00FF3ECA. This is validated
; entry three of the 13-entry pointer table at +0x3414, dispatched through
; the indexed JMP paths at +0x22FA and +0x2308. It subtracts $00210000 from
; D0, adds $00090000, and stores the adjusted value at $FFC3A6. It points A1
; at the adjacent record at +0x3ECA and calls preserved helper +0x5232. Carry
; set returns; on success it writes $0180/$00A0/$0002 at record offsets
; +$0A/+$0E/+$08, sets $FFC414/$FFC415 to $FF, writes $000A4000 to $FFC388
; and sets bit three at $FFC353. The pointer-table slot and local record/state
; path support inferred game-specific ownership; input and field meanings
; remain unassigned. Record data and helper body stay outside this source.
; Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff3e74

address_base_value      equ     $00210000
address_bias_value      equ     $00090000
adjusted_address_field  equ     $00ffc3a6
record_field_base       equ     $00ff3eca
record_lookup_helper    equ     $00ff5232
record_status_flag_0    equ     $00ffc414
record_status_flag_1    equ     $00ffc415
record_asset_field      equ     $00ffc388
record_ready_bits       equ     $00ffc353

srun_m_table_pointer_record_handler_3e74:
        subi.l  #address_base_value,d0
        addi.l  #address_bias_value,d0
        move.l  d0,adjusted_address_field.l
        lea.l   record_field_base.l,a1
        bsr.w   record_lookup_helper
        bcc.s   srun_m_table_pointer_record_handler_found
        rts

srun_m_table_pointer_record_handler_found:
        move.w  #$0180,$0a(a1)
        move.w  #$00a0,$0e(a1)
        move.w  #$0002,$08(a1)
        move.b  #$ff,record_status_flag_0.l
        move.b  #$ff,record_status_flag_1.l
        move.l  #$000a4000,record_asset_field.l
        bset.b  #$03,record_ready_bits.l
        rts

srun_m_table_pointer_record_handler_3e74_end:
        ifne    srun_m_table_pointer_record_handler_3e74_end-$00ff3eca
        fail    "SRUN_M table pointer-record handler size/layout changed"
        endif
