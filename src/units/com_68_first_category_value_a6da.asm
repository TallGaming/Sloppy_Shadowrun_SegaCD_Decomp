; COM_68.P [0xA6DA,0xA710), seventeen instructions, two RTS exits.
; Scan exactly seven IDs at 21AD8E for the first unsigned value 11..14.
; Return its byte at table[ID * 24 + 0x16] in D1.w, or zero in D1.w.
; Preserve partial-word clears, first-match order, A2/A3 and DBRA effects.
; Producer A7FE fills the seven IDs after processing selected-record +0x5A.
; Mode-specific caller A972 uses the returned word in a clamped local
; calculation. This record/ID/value flow supports inferred game ownership;
; category/field/helper/supplier meanings and runtime remain unknown.
; The producer, caller, lookup table and all helpers are preserved.
        org     $FFA6DA
first_category_value:
        lea     ($21AD8E).l,a2
        move.w  #6,d6
        movea.l ($21AB92).l,a3
.scan:
        cmpi.b  #$0B,(a2)
        bcs.b   .next
        cmpi.b  #$0F,(a2)
        bcs.b   .found
.next:
        addq.l  #1,a2
        dbra    d6,.scan
        clr.w   d1
        rts
.found:
        clr.w   d0
        move.b  (a2),d0
        mulu.w  #$18,d0
        clr.w   d1
        move.b  $16(a3,d0.w),d1
        rts
        ifne    *-$FFA710
        fail    "COM_68 first-category value end mismatch"
        endif
