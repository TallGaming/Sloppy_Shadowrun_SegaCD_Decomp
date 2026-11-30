; Shadowrun Sega CD -- SRUN_A.P selection-record value loader at +0x799A
;
; Canonical [0x799A,0x79BE), runtime $00FF799A-$00FF79BE. The direct
; caller at +0x7968 is inside +0x7944, which prepares A1 as a record base,
; D3 as a stride, and D0 as a row index. On the normal selector path this
; routine reads the word at row offset +$12 into $0021AB00 and clears C;
; the caller tests C immediately after return. When $FFCFE9 equals 2, it
; tail-branches to the preserved +0x79BE comparison routine, which returns
; the carry result consumed by that same caller. The local +0x7944 list path
; passes $0021AB00 to +0x7A2E, while +0x7A2E and +0x7CA4 share the selector
; and the resource at $00237400; +0x719C reads adjacent $0021ABxx fields.
; These caller, record, and display-data relationships support inferred
; game-specific ownership. Selector values and record meanings remain
; unnamed; +0x79BE and all other helpers remain outside this source. Runtime
; behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff799a

layout_selector         equ     $00ffcfe9
selected_value_slot     equ     $0021ab00
selector_compare_entry  equ     $00ff79be
record_value_offset     equ     $0012

srun_a_selection_record_value_loader_799a:
        cmpi.b  #$02,layout_selector.l
        beq.s   selector_compare_entry
        move.w  d0,d1
        andi.w  #$00ff,d1
        mulu.w  d3,d1
        movea.l a1,a3
        adda.l  d1,a3
        move.w  record_value_offset(a3),selected_value_slot.l
        andi.w  #$fffe,sr
        rts

srun_a_selection_record_value_loader_799a_end:
        ifne    srun_a_selection_record_value_loader_799a_end-$00ff79be
        fail    "SRUN_A selection-record value loader size/layout changed"
        endif
