; Shadowrun Sega CD -- SRUN_A.P selection-list populator at +0x6D76
;
; Canonical [0x6D76,0x6DD0), runtime $00FF6D76-$00FF6DD0. The routine
; scans twenty four-byte records selected from the overlay-local table,
; ignores records whose first byte is zero, and appends each remaining
; record's original index to $FFCDEA. It passes the masked first byte and
; the matching $00237400 row-resource slot through existing helpers at
; +0xB8EC and +0x7A2E. It terminates the index list with $FF and stores the
; number of retained entries at A0+$42.
;
; The sole incoming BSR is +0x6C4A. That local path then initializes the
; cursor/window fields, calls the matched row renderer at +0x7CA4, and enters
; the matched list callback at +0x7AD8; both consume A0+$42 as the list
; count. This local menu flow supports inferred game-specific ownership.
; Ghidra does not assign the caller block an enclosing function entry, so
; its independent root and runtime reachability remain unverified. The
; record, helper, resource, and UI-state semantics remain unnamed. Helper
; bodies are preserved and runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur
; once across the 46 hash-verified executable-bearing files.
; Explicit long absolute addresses and ADDa.L's four-byte immediate retain
; the canonical encodings; the final RTS is at $00FF6DCE.

        org     $00ff6d76

record_group_index       equ     $00ffc042
record_table_base        equ     $00ffc090
record_group_stride      equ     $0050
record_stride            equ     $0004
record_count_minus_one   equ     $0013
row_resource_base        equ     $00237400
row_resource_stride      equ     $0048
index_list_buffer        equ     $00ffcdea
list_item_count_offset   equ     $0042
existing_helper_b8ec     equ     $00ffb8ec
existing_helper_7a2e     equ     $00ff7a2e

srun_a_selection_list_populator_6d76:
        move.w  record_group_index.l,d0
        mulu.w  #record_group_stride,d0
        addi.l  #record_table_base,d0
        movea.l d0,a1
        lea.l   row_resource_base.l,a2
        lea.l   index_list_buffer.l,a4
        move.w  #record_count_minus_one,d6
        clr.w   d5
        clr.w   d4

srun_a_selection_list_populator_scan:
        move.b  (a1),d0
        beq.b   srun_a_selection_list_populator_next
        andi.b  #$7f,d0
        movem.l d4-d6/a1-a2/a4,-(sp)
        bsr.w   existing_helper_b8ec
        bsr.w   existing_helper_7a2e
        movem.l (sp)+,d4-d6/a1-a2/a4
        move.b  d4,(a4)+
        addq.w  #$01,d5
        adda.l  #row_resource_stride,a2

srun_a_selection_list_populator_next:
        addq.w  #$01,d4
        addq.l  #record_stride,a1
        dbra    d6,srun_a_selection_list_populator_scan
        move.b  #$ff,(a4)
        move.w  d5,list_item_count_offset(a0)
        rts

srun_a_selection_list_populator_6d76_end:
        ifne    srun_a_selection_list_populator_6d76_end-srun_a_selection_list_populator_6d76-90
        fail    "SRUN_A selection-list populator must be 90 bytes"
        endif
        ifne    srun_a_selection_list_populator_6d76_end-$00ff6dd0
        fail    "SRUN_A selection-list populator size/layout changed"
        endif
