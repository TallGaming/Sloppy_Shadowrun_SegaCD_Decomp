; COM_68.P [0x5A8A,0x5AA8), six instructions through RTS.
; Snapshot the selected record and its word selector, then call preserved
; state dispatcher 0x5AA8. Preserve A1/D0 side effects and the actual call.
; Three callers are selected by 21ABEC through table 0x44BE; they use
; this context while writing record +0x7C and awaiting its transition.
; The local record/state lifecycle supports inferred game ownership;
; field/helper/supplier meanings and runtime remain unknown.
        org     $FF5A8A
record_context_capture:
        movea.l ($21ABD4).l,a1
        move.w  ($21ABD8).l,d0
        move.l  a1,($21ABDA).l
        move.w  d0,($21ABE2).l
        bsr.w   $FF5AA8
        rts
        ifne    *-$FF5AA8
        fail    "COM_68 record-context capture end mismatch"
        endif
