; Shadowrun Sega CD -- SRUN_A.P high-byte lookup index at +0x132A
;
; Canonical [0x132A,0x1346), runtime $00FF132A-$00FF1346. The routine
; compares D1's high byte with eight consecutive bytes beginning at $FFCF9A.
; On a match it returns the zero-based byte index in D0. If there is no
; match, D0 is also zero, so the result alone does not distinguish slot zero
; from a failed search. The caller at +0x1172 uses D0 to index a separate
; state table at $FFC8A0. Field meanings and runtime behavior are unobserved.
        org     $00ff132a

srun_a_high_byte_table_index_lookup_132a:
        lea.l   $ffcf9a.l,a2
        lsr.w   #8,d1
        move.w  #7,d4
        clr.w   d0

.scan:
        cmp.b   (a2)+,d1
        beq.b   .done
        addq.w  #1,d0
        dbra    d4,.scan
        clr.w   d0

.done:
        rts

srun_a_high_byte_table_index_lookup_132a_end:
        ifne    srun_a_high_byte_table_index_lookup_132a_end-$00ff1346
        fail    "SRUN_A high-byte lookup size/layout changed"
        endif
