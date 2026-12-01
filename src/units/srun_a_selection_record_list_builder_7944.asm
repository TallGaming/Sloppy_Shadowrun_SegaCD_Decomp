; Shadowrun Sega CD -- SRUN_A.P selection-record list builder at +0x7944
;
; Canonical [0x7944,0x799A), runtime $00FF7944-$00FF799A. The complete
; 24-instruction body has one incoming BSR at +0x7870 from callback +0x7864.
; Matched setup +0x7826 registers +0x7864 through the preserved allocator
; at +0x314E and stores A1, D2, and D3 in the callback record at +$34, +$3C,
; and +$1E. This routine uses those fields as a record base, a 32-bit mask,
; and an index stride. For each set mask bit it calls the matched value loader
; at +0x799A; when that returns C clear, it stages the selected record through
; matched +0x7A2E, appends the current index byte to $00FFCDEA, and advances
; the resource destination by $60. After 32 mask positions it appends $FF and
; stores the output count at record offset +$42. Local callback, record,
; helper, and resource paths support inferred game-specific ownership; field,
; resource, and rendered-value meanings plus runtime behavior remain unknown.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff7944

record_base_offset       equ     $0034
record_mask_offset       equ     $003c
record_stride_offset     equ     $001e
record_output_count      equ     $0042
resource_destination     equ     $00237400
selected_value_slot      equ     $0021ab00
list_output_buffer       equ     $00ffcdea
value_loader_799a        equ     $00ff799a
glyph_stager_7a2e        equ     $00ff7a2e

srun_a_selection_record_list_builder_7944:
        movea.l record_base_offset(a0),a1
        move.w  record_stride_offset(a0),d3
        move.l  record_mask_offset(a0),d2
        lea.l   resource_destination.l,a2
        lea.l   list_output_buffer.l,a4
        move.w  #$001f,d6
        clr.w   d0
        clr.w   d4

.scan_mask:
        lsr.l   #$01,d2
        bcc.s   .next_index
        bsr.w   value_loader_799a
        bcs.s   .next_index
        movem.l d0-d7/a1-a4,-(sp)
        move.w  selected_value_slot.l,d0
        bsr.w   glyph_stager_7a2e
        movem.l (sp)+,d0-d7/a1-a4
        move.b  d0,(a4)+
        addq.w  #$01,d4
        adda.l  #$0060,a2

.next_index:
        addq.w  #$01,d0
        dbra    d6,.scan_mask
        move.b  #$ff,(a4)
        move.w  d4,record_output_count(a0)
        rts

srun_a_selection_record_list_builder_7944_end:
        ifne    srun_a_selection_record_list_builder_7944_end-$00ff799a
        fail    "SRUN_A selection-record list builder size/layout changed"
        endif
