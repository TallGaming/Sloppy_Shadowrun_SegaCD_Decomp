; Shadowrun Sega CD -- SRUN_A.P state-table index lookup at +0xA6E0
;
; Canonical [0xA6E0,0xA716), runtime $00FFA6E0-$00FFA716. The current word
; at $FFBFE6 indexes the overlay-local byte map at $FFBFEC. The mapped byte is
; searched in the compact list at $FFCDEA, terminated by $FF. A match writes
; its zero-based list position to A0+$40; reaching the terminator clears
; A0+$40. The local caller at +0xA68C prepares adjacent object state before
; invoking this lookup, and the following +0xA716 routine consumes the same
; object field and list. No meanings are assigned to the map values or state.
; Runtime remains unobserved.
        org     $00ffa6e0

current_state_value       equ $00ffbfe6
state_value_map           equ $00ffbfec
compact_state_list        equ $00ffcdea

srun_a_state_table_index_lookup_a6e0:
        move.w  current_state_value.l,d1
        lea.l   state_value_map.l,a2
        clr.w   d0
        move.b  (a2,d1.w),d0
        lea.l   compact_state_list.l,a2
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

srun_a_state_table_index_lookup_a6e0_end:
        ifne    srun_a_state_table_index_lookup_a6e0_end-$00ffa716
        fail    "SRUN_A state-table index lookup size/layout changed"
        endif
