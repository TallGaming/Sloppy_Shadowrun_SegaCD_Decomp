; Shadowrun Sega CD -- SRUN_A.P overlay-state field transfer at +0xA816
;
; Canonical [0xA816,0xA896), runtime $00FFA816-$00FFA896. The local wrapper
; at +0xA3A0 calls this routine and returns. It reads an index from $FFBD34,
; copies three indexed bytes from the overlay tables at $FFBD66/$FFBD76/
; $FFBD86 into $FFCDB8/$FFCDBA/$FFCDBC, and copies three companion words
; from $FFBD96/$FFBD98/$FFBD9A into $FFCDBE/$FFCDC0/$FFCDC2. It sets bits
; zero and one in $FFCDB8, then clears each bit when the matching transferred
; value at $FFCDBA/$FFCDBC is zero. The values and their meanings remain
; unnamed. No incoming reference to wrapper +0xA3A0 was recovered. The fixed
; overlay-local table paths and field assembly, alongside the neighboring
; selector/lookup code, support inferred game-specific ownership; runtime
; reachability remains unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ffa816

state_record_index       equ     $00ffbd34
state_record_table_0     equ     $00ffbd66
state_record_table_1     equ     $00ffbd76
state_record_table_2     equ     $00ffbd86
state_record_word_0      equ     $00ffbd96
state_record_word_1      equ     $00ffbd98
state_record_word_2      equ     $00ffbd9a
transferred_flags        equ     $00ffcdb8
transferred_value_0      equ     $00ffcdba
transferred_value_1      equ     $00ffcdbc
transferred_word_0       equ     $00ffcdbe
transferred_word_1       equ     $00ffcdc0
transferred_word_2       equ     $00ffcdc2

srun_a_overlay_state_field_transfer_a816:
        move.w  state_record_index.l,d0
        clr.w   d1
        lea.l   state_record_table_0.l,a1
        move.b  (a1,d0.w),d1
        move.w  d1,transferred_flags.l
        lea.l   state_record_table_1.l,a1
        move.b  (a1,d0.w),d1
        move.w  d1,transferred_value_0.l
        lea.l   state_record_table_2.l,a1
        move.b  (a1,d0.w),d1
        move.w  d1,transferred_value_1.l
        move.w  state_record_word_0.l,transferred_word_0.l
        move.w  state_record_word_1.l,transferred_word_1.l
        move.w  state_record_word_2.l,transferred_word_2.l
        ori.w   #$0003,transferred_flags.l
        tst.w   transferred_value_0.l
        bne.s   srun_a_overlay_state_field_transfer_check_second
        andi.w  #$fffe,transferred_flags.l

srun_a_overlay_state_field_transfer_check_second:
        tst.w   transferred_value_1.l
        bne.s   srun_a_overlay_state_field_transfer_done
        andi.w  #$fffd,transferred_flags.l

srun_a_overlay_state_field_transfer_done:
        rts

srun_a_overlay_state_field_transfer_a816_end:
        ifne    srun_a_overlay_state_field_transfer_a816_end-$00ffa896
        fail    "SRUN_A overlay-state field transfer size/layout changed"
        endif
