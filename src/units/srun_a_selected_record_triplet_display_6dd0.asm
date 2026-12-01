; Shadowrun Sega CD -- SRUN_A.P selected-record triplet display at +0x6DD0
;
; Canonical [0x6DD0,0x6E58), 136 bytes / 30 M68000 instructions.
; Select a four-byte record within a $50-byte group. Save the group base
; at $FFCFEA, pass the record's first byte masked to seven bits to preserved
; helper +0xB8EC, then copy the other three bytes to $21AB10-$21AB12.
; Matched +0x719C/+0x70FA prepare the local display. A three-entry loop
; calls preserved +0x728E for $FF or +0x726C otherwise, with D5 starting at
; $C52E and increasing by $100 for each entry. These names describe byte
; flow only; record, resource, helper and rendered-value meanings are unknown.
;
; Sole BSR +0x6B3C is in callback +0x6B30. Setup +0x6B10 registers that
; callback through preserved +0x314E. The local callback/record/render path
; supports inferred game-specific ownership. Ghidra has no enclosing caller
; body; the broader caller root and runtime reachability remain unverified.
; Existing helpers and the adjacent matched +0x6D76 body remain unchanged.
;
; Exact bytes and complete aligned signature each occur once across all
; 46 inventory-hash-verified executables. Explicit absolute long operands,
; zero index displacement and branch widths retain the original encodings.

        org     $00ff6dd0

record_group_index      equ     $00ffc042
record_group_stride     equ     $0050
record_table_base       equ     $00ffc090
saved_record_group      equ     $00ffcfea
selected_record_word    equ     $00ff6c06
triplet_first           equ     $0021ab10
triplet_second          equ     $0021ab11
triplet_third           equ     $0021ab12
existing_helper_b8ec    equ     $00ffb8ec
existing_panel_719c     equ     $00ff719c
existing_display_70fa   equ     $00ff70fa
existing_sentinel_728e  equ     $00ff728e
existing_value_726c     equ     $00ff726c

srun_a_selected_record_triplet_display_6dd0:
        move.w  record_group_index.l,d0
        mulu.w  #record_group_stride,d0
        addi.l  #record_table_base,d0
        move.l  d0,saved_record_group.l
        move.w  selected_record_word.l,d0
        lsl.w   #2,d0
        movea.l saved_record_group.l,a2
        move.b  $00(a2,d0.w),d0
        andi.w  #$007f,d0
        bsr.w   existing_helper_b8ec
        move.w  selected_record_word.l,d0
        lsl.w   #2,d0
        movea.l saved_record_group.l,a2
        move.b  $01(a2,d0.w),triplet_first.l
        move.b  $02(a2,d0.w),triplet_second.l
        move.b  $03(a2,d0.w),triplet_third.l
        bsr.w   existing_panel_719c
        bsr.w   existing_display_70fa
        lea.l   triplet_first.l,a4
        move.w  #$c52e,d5
        move.w  #2,d6

srun_a_selected_record_triplet_display_loop:
        move.b  (a4)+,d0
        cmpi.b  #$ff,d0
        bne.b   srun_a_selected_record_triplet_display_value
        bsr.w   existing_sentinel_728e
        bra.b   srun_a_selected_record_triplet_display_next

srun_a_selected_record_triplet_display_value:
        bsr.w   existing_value_726c

srun_a_selected_record_triplet_display_next:
        addi.w  #$0100,d5
        dbra    d6,srun_a_selected_record_triplet_display_loop
        rts

srun_a_selected_record_triplet_display_6dd0_end:
        ifne    srun_a_selected_record_triplet_display_6dd0_end-$00ff6e58
        fail    "SRUN_A selected-record triplet display size/layout changed"
        endif
