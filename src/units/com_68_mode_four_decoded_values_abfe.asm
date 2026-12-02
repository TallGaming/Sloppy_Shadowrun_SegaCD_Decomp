; COM_68.P [ABFE,AC64), mode-4 branch of dispatcher 5AA8.
; Decode selected word 21AAE4 using preserved AFDE; project six bytes
; from 21AB52..57 into local state low bytes. Zero word 21AAF4 before
; its byte update and publish zero-extended 21AB55 at FFCE00.
; Preserve all untouched bytes of the other destination words.
; The mode/record/decoded-value state flow supports inferred game
; ownership; exact field meanings, supplier and runtime unknown.
; Shared decoding helper and all table/input bytes remain preserved.
        org $FFABFE
setup_mode_four_decoded_values:
        move.w ($21AAE4).l,d0
        bsr.w $FFAFDE
        move.b ($21AB52).l,($21AAEB).l
        move.b ($21AB53).l,($21AAED).l
        move.b ($21AB54).l,($21AAE7).l
        move.b ($21AB55).l,($21AAE9).l
        move.b ($21AB56).l,($21AAEF).l
        move.b ($21AB57).l,($21AAF1).l
        clr.w ($21AAF4).l
        move.b ($21AB59).l,($21AAF5).l
        clr.w d1
        move.b ($21AB55).l,d1
        move.w d1,($FFCE00).l
        rts
        ifne *-$FFAC64
        fail "COM_68 mode four decoded values end mismatch"
        endif
