; Shadowrun Sega CD -- COM_34.P stream-record publish setup at +0xA4F2
;
; Canonical [0xA4F2,0xA536), 68 bytes / 14 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4DA is entry 8 of ten in
; [0xA4BA,0xA4E2), indexed through A3 at +0x8A74 and called at +0x8A78.
;
; Register preserved callback +0xB5F8, use returned A1 as the record A0,
; call +0x43AC, set word +$22=$0100 and local pointer +$34=$FF9EFC, then
; call +0x4E6A. Install preserved continuation +0xB326 at +$1A. Pass the
; zero-extended record byte +$4E to preserved +0xB5DC, increment $FFCEB1
; and publish record byte +$01 at $FFCFE0.
;
; +0xB5DC establishes record +$1E and +$2A for the callback's indexed
; word stream. Reviewed stream exits +0xB6C2/+0xB6CE decrement the same
; counter; +0xB6C8 reads the +$1A continuation. This local table/record/
; stream/counter path supports inferred game-specific ownership. Field,
; payload, helper and event meanings and runtime remain unknown. All helper,
; callback, continuation, input-table and payload bytes are preserved.

        org     $00ffa4f2

existing_callback_b5f8 equ     $00ffb5f8
existing_register_3be8 equ     $00ff3be8
existing_helper_43ac   equ     $00ff43ac
existing_data_9efc     equ     $00ff9efc
existing_helper_4e6a   equ     $00ff4e6a
existing_finish_b326   equ     $00ffb326
existing_index_b5dc    equ     $00ffb5dc
local_counter_ceb1     equ     $00ffceb1
published_byte_cfe0    equ     $00ffcfe0

com_34_stream_record_publish_setup_a4f2:
        lea.l   existing_callback_b5f8.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_43ac
        move.w  #$0100,$22(a0)
        move.l  #existing_data_9efc,$34(a0)
        bsr.w   existing_helper_4e6a
        move.l  #existing_finish_b326,$1a(a0)
        clr.w   d0
        move.b  $4e(a0),d0
        bsr.w   existing_index_b5dc
        addq.b  #1,local_counter_ceb1.l
        move.b  $01(a0),published_byte_cfe0.l
        rts

com_34_stream_record_publish_setup_a4f2_end:
        ifne    com_34_stream_record_publish_setup_a4f2_end-$00ffa536
        fail    "COM_34 stream record publish setup size/layout changed"
        endif
