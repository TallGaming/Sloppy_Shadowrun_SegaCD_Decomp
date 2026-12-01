; Shadowrun Sega CD -- COM_51.P flag-conditioned record setup at +0xA548
;
; Canonical [0xA548,0xA578), 48 bytes / 11 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4CC is entry 5 of seven in
; [0xA4B8,0xA4D4), loaded into A3 at +0x8A74 and called at +0x8A78.
;
; Register preserved callback +0xA578 through +0x3BE8, use returned A1 as
; A0 and call +0x43AC. Set record word +$22=$0100 and local payload pointer
; +$34=$FFA588, then call +0x4E6A. If bit 6 of record byte +$07 is set,
; also call preserved +0xB0A0 before returning.
;
; The callback passes record byte +$59 and local table +0xB1FE through
; preserved +0x64BE. +0xB0A0 reads record +$62/+$63, publishes $FFB09E/F
; and sets up a record-pool path at $FFD000. This local dispatch/record/
; payload/flag path supports inferred game-specific ownership. Field, payload,
; table, helper and event meanings and runtime remain unknown. Preserve every
; helper, callback, input table and payload byte outside this unit.

        org     $00ffa548

existing_callback_a578 equ     $00ffa578
existing_register_3be8 equ     $00ff3be8
existing_helper_43ac   equ     $00ff43ac
existing_payload_a588  equ     $00ffa588
existing_helper_4e6a   equ     $00ff4e6a
existing_flag_b0a0     equ     $00ffb0a0

com_51_flag_conditioned_record_setup_a548:
        lea.l   existing_callback_a578.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_43ac
        move.w  #$0100,$22(a0)
        move.l  #existing_payload_a588,$34(a0)
        bsr.w   existing_helper_4e6a
        btst.b  #6,$07(a0)
        beq.b   .return
        bsr.w   existing_flag_b0a0
.return:
        rts

com_51_flag_conditioned_record_setup_a548_end:
        ifne    com_51_flag_conditioned_record_setup_a548_end-$00ffa578
        fail    "COM_51 flag-conditioned record setup size/layout changed"
        endif
