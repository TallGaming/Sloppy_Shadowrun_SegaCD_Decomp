; Shadowrun Sega CD -- SRUN_A.P selected-group index lookup at +0xA69E
;
; Canonical [0xA69E,0xA6C8), runtime $00FFA69E-$00FFA6C8. The routine reads
; the current identifier from $FFBFE6 and scans the compact byte list at
; $FFCDE2, which is built by the nearby +0xA522 routine and terminated by
; $FF. A match stores the list position in A0+$40; reaching the terminator
; without a match clears A0+$40. The direct caller at +0xA51C invokes this
; lookup immediately after +0xA522 builds the list. A second caller at
; +0xA3CC uses the same result field in its local object setup path. No
; semantic names are assigned to the identifier values or object state.
;
; The linked list builder, both in-overlay callers, exact-byte uniqueness and
; complete aligned-signature uniqueness support inferred game-specific
; ownership. Runtime behavior remains unobserved.

        org     $00ffa69e

current_identifier    equ     $00ffbfe6
compact_identifier_list equ   $00ffcde2

srun_a_selected_group_index_lookup_a69e:
        move.w  current_identifier.l,d0
        lea     compact_identifier_list.l,a2
        clr.w   d1
.scan:
        move.b  (a2)+,d2
        cmpi.b  #$ff,d2
        beq.b   .missing
        cmp.b   d2,d0
        beq.b   .found
        addq.w  #1,d1
        bra.b   .scan
.found:
        move.w  d1,$0040(a0)
        rts
.missing:
        clr.w   $0040(a0)
        rts

srun_a_selected_group_index_lookup_a69e_end:
        ifne    srun_a_selected_group_index_lookup_a69e_end-$00ffa6c8
        fail    "SRUN_A selected-group index lookup size/layout changed"
        endif
