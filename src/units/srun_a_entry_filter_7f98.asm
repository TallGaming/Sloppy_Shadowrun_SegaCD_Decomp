; Shadowrun Sega CD -- SRUN_A.P selected-entry filter/reset
;
; Canonical [0x7F98,0x7FDE), runtime $00FF7F98-$00FF7FDE.
; Entry 21 of the +0x4F82 script-handler table; the +0x1F8C/+0x1F9A
; consumers reach it through indexed MOVEA followed by JMP (A2).
;
; Clear bit 7 in the entry selected by $FFC29A, then set that selector
; to one. Scan nineteen four-byte entries at offsets $04 through $4C
; relative to $FFC0E0. Entries whose first unsigned byte is at least
; eight are cleared with two word stores. Finally set bit 7 at offset 4.
; These names describe state accesses without assigning gameplay roles.
; The immediate MOVE.W #0 stores deliberately retain the original form.

        org     $00ff7f98

selector_slot_c29a      equ     $00ffc29a
entry_bank_c0e0         equ     $00ffc0e0

srun_a_entry_filter_7f98:
        lea.l   selector_slot_c29a.l,a1
        lea.l   entry_bank_c0e0.l,a2
        clr.w   d0
        move.b  (a1),d0
        lsl.w   #2,d0
        andi.b  #$7f,$00(a2,d0.w)
        move.b  #1,(a1)
        move.w  #$0012,d5
        move.w  #$0004,d0
.entry_loop:
        cmpi.b  #8,$00(a2,d0.w)
        bcs.b   .next_entry
        move.w  #$0000,$00(a2,d0.w)
        move.w  #$0000,$02(a2,d0.w)
.next_entry:
        addq.w  #4,d0
        dbra    d5,.entry_loop
        ori.b   #$80,$0004(a2)
        rts

srun_a_entry_filter_7f98_end:
        ifne    srun_a_entry_filter_7f98_end-$00ff7fde
        fail    "SRUN_A entry filter size/layout changed"
        endif
