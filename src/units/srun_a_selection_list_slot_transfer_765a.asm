; Shadowrun Sega CD -- SRUN_A.P selection-list slot transfer at +0x765A
;
; Canonical [0x765A,0x76B2), runtime $00FF765A-$00FF76B2 (88 bytes).
; The complete 24-instruction Ghidra body ends at RTS +0x76B0; distinct
; helper entry +0x76B2 begins immediately after it. The only incoming call
; is BSR.W +0x7648 from callback +0x763C. Setup block +0x761C passes that
; callback to preserved helper +0x314E, then sets $FFC415/$FFC414 on success.
; The callback calls preserved helpers +0x42DC/+0x3250 around this routine,
; clears $FFC414, and continues to +0x320E.
;
; This routine derives a source base from the word at $FFC042 and $FFC21C,
; then examines six consecutive bytes. It skips zero and $11; other entries
; are combined with their slot index and passed through local helper +0x76B2,
; preserved helper +0xB912, and preserved helper +0x7E56. D5 starts at
; $C186 and advances by $100 after a processed entry. The callback and local
; state path support inferred game-specific ownership; field, helper, and
; display meanings and runtime behavior remain unknown or unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur
; once across the 46 hash-verified executable-bearing files.

        org     $00ff765a

state_list_group_index  equ     $00ffc042
state_list_base         equ     $00ffc21c
first_display_position  equ     $c186
display_position_step   equ     $0100
slot_count_minus_one    equ     $0005
skip_entry_value        equ     $11
overlay_helper_76b2     equ     $00ff76b2
preserved_helper_b912   equ     $00ffb912
preserved_helper_7e56   equ     $00ff7e56

srun_a_selection_list_slot_transfer_765a:
        move.w  #first_display_position,d5
        move.w  state_list_group_index.l,d0
        lsl.w   #$06,d0
        andi.l  #$0000ffff,d0
        addi.l  #state_list_base,d0
        movea.l d0,a1
        move.w  #slot_count_minus_one,d6

.next_slot:
        move.b  (a1)+,d0
        beq.s   .advance_slot
        cmpi.b  #skip_entry_value,d0
        beq.s   .advance_slot
        movem.l d5,-(a7)
        movem.l d5-d6/a1,-(a7)
        move.w  #slot_count_minus_one,d1
        sub.w   d6,d1
        bsr.w   overlay_helper_76b2
        bsr.w   preserved_helper_b912
        movem.l (a7)+,d5-d6/a1
        move.w  #skip_entry_value,d7
        bsr.w   preserved_helper_7e56
        movem.l (a7)+,d5
        addi.w  #display_position_step,d5

.advance_slot:
        dbra    d6,.next_slot
        rts

srun_a_selection_list_slot_transfer_765a_end:
        ifne    srun_a_selection_list_slot_transfer_765a_end-$00ff76b2
        fail    "SRUN_A selection-list slot transfer size/layout changed"
        endif
