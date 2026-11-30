; Shadowrun Sega CD -- SRUN_A.P compact state-list builder at +0x6680
;
; Canonical [0x6680,0x66CA), runtime $00FF6680-$00FF66CA. The routine scans
; six byte entries at $FFC2A7. Each nonzero entry appends its zero-based
; source index and value to the compact list at $FFCDEA, then calls the local
; record loader at +0xB936 and state/label helper at +0x66CA. D2 counts the
; enabled entries; a $FFFF word terminates the list. The caller at +0x652E
; stores that count in A0+$42, while +0x6648 rebuilds the list after updating
; an entry. The local table, emitted index/value pairs and consumers establish
; game-specific ownership without naming entry values or labels. Runtime is
; unobserved.
        org     $00ff6680

selection_record_loader_b936 equ $00ffb936
state_record_label_helper_66ca equ $00ff66ca

srun_a_compact_state_list_builder_6680:
        move.w  #$c48c,d5
        lea.l   $00ffc2a7.l,a1
        lea.l   $00ffcdea.l,a2
        clr.w   d0
        clr.w   d2
        move.w  #$0005,d6
.entry_loop:
        move.b  (a1)+,d1
        beq.b   .next_entry
        move.b  d0,(a2)+
        move.b  d1,(a2)+
        movem.l d0/d2/d5-d6/a1-a2,-(sp)
        movem.l d1/d5,-(sp)
        bsr.w   selection_record_loader_b936
        movem.l (sp)+,d1/d5
        bsr.w   state_record_label_helper_66ca
        movem.l (sp)+,d0/d2/d5-d6/a1-a2
        addq.w  #1,d2
        addi.w  #$0100,d5
.next_entry:
        addq.w  #1,d0
        dbra    d6,.entry_loop
        move.w  #$ffff,(a2)
        rts

srun_a_compact_state_list_builder_6680_end:
        ifne    srun_a_compact_state_list_builder_6680_end-$00ff66ca
        fail    "SRUN_A compact state-list builder size/layout changed"
        endif
