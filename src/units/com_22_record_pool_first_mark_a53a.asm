; Shadowrun Sega CD -- COM_22.P first eligible record mark at +0xA53A
;
; Canonical [0xA53A,0xA570), 54 bytes / 13 M68000 instructions.
; Main-CPU overlay base $FF0000; adjacent +0xA570 is maintained separately.
; Sole BSR at +0xA510 is the callback address supplied by +0xA4E8 to
; preserved +0x3BE8. The canonical pointer at +0xA4A6 is table entry 16,
; consumed by the indexed dispatch at +0x1BF8/+0x1C06.
;
; Scan 32 records at $FFD000 with $80-byte stride. Select the first whose
; byte +$47 equals 5 and whose bit 5 at +$07 is clear. Set its +$7C byte
; to $FF and return C clear; return C set when all records fail the tests.
; The caller tests BCS and loops through preserved helpers on success.
; Local +0xA62A reads +$7C and branches on $FF at +0xA684.
;
; This local dispatch/callback/record path supports inferred game-specific
; ownership. Record/field/helper/event meanings and runtime remain unknown.
; Preserve all helper bodies, the dispatch table and neighboring code.
; Retain the original SR immediate operations rather than changing to CCR.

        org     $00ffa53a

record_pool             equ     $00ffd000
record_count_minus_one  equ     31
record_stride           equ     $80
record_kind_offset      equ     $47
record_flags_offset     equ     $07
record_mark_offset      equ     $7c

com_22_record_pool_first_mark_a53a:
        lea.l   record_pool.l,a1
        move.w  #record_count_minus_one,d6
.scan:
        cmpi.b  #5,record_kind_offset(a1)
        bne.b   .next
        btst.b  #5,record_flags_offset(a1)
        bne.b   .next
        move.b  #$ff,record_mark_offset(a1)
        andi.w  #$fffe,sr
        rts
.next:
        adda.l  #record_stride,a1
        dbra    d6,.scan
        ori.w   #1,sr
        rts

com_22_record_pool_first_mark_a53a_end:
        ifne    com_22_record_pool_first_mark_a53a_end-$00ffa570
        fail    "COM_22 first record mark size/layout changed"
        endif
