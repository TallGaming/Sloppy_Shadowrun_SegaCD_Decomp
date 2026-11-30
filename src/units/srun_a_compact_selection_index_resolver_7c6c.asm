; Shadowrun Sega CD -- SRUN_A.P compact-selection index resolver at +0x7C6C
;
; Canonical [0x7C6C,0x7C96), runtime $00FF7C6C-$00FF7C96. It reads the
; selected entry value from $FFCF F4 and scans the compact list at $FFCDEA.
; On a match it stores the zero-based list position in A0+$40; if the $FF
; sentinel is reached first, it clears A0+$40. This is the reverse mapping
; of the adjacent +0x7C54 entry-to-value helper and uses the same cursor and
; compact-list fields as the +0x7CA4 renderer. No static incoming reference
; to this entry was recovered, so ownership is inferred from its paired
; overlay-local menu-state contract; runtime reachability remains unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff7c6c

selected_entry_value    equ     $00ffcff4
compact_entry_list      equ     $00ffcdea
selected_list_index     equ     $0040
list_end_marker         equ     $00ff

srun_a_compact_selection_index_resolver_7c6c:
        clr.w   d2
        move.w  selected_entry_value.l,d0
        lea.l   compact_entry_list.l,a1

srun_a_compact_selection_index_resolver_scan:
        move.b  (a1)+,d1
        cmpi.b  #list_end_marker,d1
        beq.s   srun_a_compact_selection_index_resolver_not_found
        cmp.b   d1,d0
        beq.s   srun_a_compact_selection_index_resolver_found
        addq.w  #$01,d2
        bra.s   srun_a_compact_selection_index_resolver_scan

srun_a_compact_selection_index_resolver_found:
        move.w  d2,selected_list_index(a0)
        rts

srun_a_compact_selection_index_resolver_not_found:
        clr.w   selected_list_index(a0)
        rts

srun_a_compact_selection_index_resolver_7c6c_end:
        ifne    srun_a_compact_selection_index_resolver_7c6c_end-$00ff7c96
        fail    "SRUN_A compact-selection index resolver size/layout changed"
        endif
