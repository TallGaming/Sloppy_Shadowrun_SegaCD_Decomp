; Shadowrun Sega CD -- COM_33.P flagged record setup at +0xA4E2
;
; Canonical [0xA4E2,0xA512), 48 bytes / 10 M68000 instructions.
; Main-CPU overlay base $FF0000. Canonical pointer +0xA4CC is table entry
; 6 in [0xA4B4,0xA4D4), called indirectly at +0x8A78 after indexing the
; input record byte +$01(A2). No direct BSR caller was found.
;
; Register preserved callback +0xA512 through +0x3BE8 and use returned A1
; as A0. Call +0x43AC, write word +$22=$0100, install local payload
; +0xA534 at longword +$34, call +0x4E6A, set $FFCEB2 to $FF, then call
; +0x3EFA. The callback reads the same flag and, when zero, calls helpers,
; sets record byte +$47 to 2 and installs continuation +0x8AD2 at +$02.
;
; The local dispatch/callback/flag/payload path supports inferred game-
; specific ownership. Full flag lifecycle, payload/field/helper/event meanings
; and runtime remain unknown. Preserve every helper, callback and data byte.

        org     $00ffa4e2

existing_callback_a512 equ     $00ffa512
existing_register_3be8 equ     $00ff3be8
existing_helper_43ac   equ     $00ff43ac
existing_payload_a534  equ     $00ffa534
existing_helper_4e6a   equ     $00ff4e6a
local_flag_ceb2        equ     $00ffceb2
existing_helper_3efa   equ     $00ff3efa

com_33_flagged_record_setup_a4e2:
        lea.l   existing_callback_a512.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_43ac
        move.w  #$0100,$22(a0)
        move.l  #existing_payload_a534,$34(a0)
        bsr.w   existing_helper_4e6a
        move.b  #$ff,local_flag_ceb2.l
        bsr.w   existing_helper_3efa
        rts

com_33_flagged_record_setup_a4e2_end:
        ifne    com_33_flagged_record_setup_a4e2_end-$00ffa512
        fail    "COM_33 flagged record setup size/layout changed"
        endif
