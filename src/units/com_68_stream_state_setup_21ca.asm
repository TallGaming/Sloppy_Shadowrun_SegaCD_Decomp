; COM_68.P [0x21CA,0x21F6), independently selected stream-command entry.
; Table [0x161E,0x17EE) slot 106 is consumed at 0x160E/0x1612.
; D0.w is the second command word; FFC40C points past those two words.
; The nonzero path transfers three further words to local state. The zero
; path advances only A0, deliberately leaving the stored stream pointer alone.
; Both paths continue in preserved entry 0x21F6; this unit has no own RTS.
; Local record producer 0x2C3E..0x2C74 populates the same four words from
; FFC012..FFC015 before calling 0x21F6. This supports inferred game ownership;
; field/helper/supplier meanings and runtime remain unknown. Helpers preserved.
        org     $FF21CA
stream_state_setup:
        movea.l ($FFC40C).l,a0
        tst.w   d0
        bne.b   .read_words
        addq.l  #6,a0
        bra.b   continuation
.read_words:
        move.w  d0,($21ABA2).l
        move.w  (a0)+,($21ABA4).l
        move.w  (a0)+,($21AB9E).l
        move.w  (a0)+,($21ABA0).l
        move.l  a0,($FFC40C).l
continuation:
        ifne    *-$FF21F6
        fail    "COM_68 stream-state end address mismatch"
        endif
        ifne    *-stream_state_setup-44
        fail    "COM_68 stream-state length mismatch"
        endif
