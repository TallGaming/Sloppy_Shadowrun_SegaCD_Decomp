; Shadowrun Sega CD -- COM_61.P callback/continuation record setup at +0xA5BC
;
; Canonical [0xA5BC,0xA5EC), 48 bytes / 10 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4CC is entry 6 of twelve in
; [0xA4B4,0xA4E4), loaded through A3 at +0x8A74 and called at +0x8A78.
;
; Register preserved callback +0xA5EC through +0x3BE8, use returned A1 as
; A0 and call +0x43AC. Set record word +$22=$0100 and local payload pointer
; +$34=$FFA61E, call +0x4E6A, install preserved +0xB294 at longword +$1A,
; then call +0x3EFA and return.
;
; Callback +0xA5EC tests $FFCEB0 before and after preserved +0x3CEA. Its
; post-call set path passes record byte +$4E to +0xB64C, increments $FFCEB1
; and installs +0xB3E8 at record +$02. The local +0xB294 path uses +$7C.
; This local dispatch/record/payload/flag/state path supports inferred game-
; specific ownership. Flag lifecycle and field/payload/helper/event meanings
; and runtime remain unknown. Preserve all callback, continuation, helper,
; input-table and payload bytes outside this unit.

        org     $00ffa5bc

existing_callback_a5ec equ     $00ffa5ec
existing_register_3be8 equ     $00ff3be8
existing_helper_43ac   equ     $00ff43ac
existing_payload_a61e  equ     $00ffa61e
existing_helper_4e6a   equ     $00ff4e6a
existing_resume_b294   equ     $00ffb294
existing_helper_3efa   equ     $00ff3efa

com_61_callback_continuation_record_setup_a5bc:
        lea.l   existing_callback_a5ec.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_43ac
        move.w  #$0100,$22(a0)
        move.l  #existing_payload_a61e,$34(a0)
        bsr.w   existing_helper_4e6a
        move.l  #existing_resume_b294,$1a(a0)
        bsr.w   existing_helper_3efa
        rts

com_61_callback_continuation_record_setup_a5bc_end:
        ifne    com_61_callback_continuation_record_setup_a5bc_end-$00ffa5ec
        fail    "COM_61 callback continuation record setup size/layout changed"
        endif
