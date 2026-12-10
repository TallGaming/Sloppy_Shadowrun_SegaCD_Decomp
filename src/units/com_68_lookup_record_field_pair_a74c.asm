; Shadowrun Sega CD -- com 68 lookup record field pair a74c.
;
; COM_68.P [0xA74C,0xA770), 36 bytes; mapped direct
; callers at +0xA9B4, +0xAB36. Matched record, option or grid state supports
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ffa74c

record_field_result_one       equ     $0021ab66
record_field_result_two       equ     $0021ab67
lookup_record_field           equ     $00ffafcc

com_68_lookup_record_field_pair_a74c:
        ; Look up record byte +$65 and return the resulting byte pair.
        movem.l d0/a3-a4,-(a7)
        clr.w   d0
        move.b  $65(a1),d0
        bsr.w   lookup_record_field
        clr.w   d1
        move.b  record_field_result_one.l,d1
        clr.w   d2
        move.b  record_field_result_two.l,d2
        movem.l (a7)+,d0/a3-a4
        rts

com_68_lookup_record_field_pair_a74c_end:
        ifne    com_68_lookup_record_field_pair_a74c_end-$00ffa770
        fail    "com_68_lookup_record_field_pair_a74c size changed"
        endif
