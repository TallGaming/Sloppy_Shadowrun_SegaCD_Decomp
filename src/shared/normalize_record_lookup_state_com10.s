; COM_10.P +$A6B6 | 32 mapped copies.
; Record fields +$5C, +$5E and +$60 feed this lookup.
; Map byte $11 to zero. Leave every other value unchanged.

        org     $00ffa6b6


normalize_record_lookup_state:
        cmpi.b  #$11,d1
        bne.b   done
        clr.w   d1

done:
        rts
