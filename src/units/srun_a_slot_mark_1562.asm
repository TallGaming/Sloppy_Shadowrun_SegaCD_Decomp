; Shadowrun Sega CD -- SRUN_A.P script-selected slot mark
;
; Canonical [0x1562,0x15C6), runtime $00FF1562-$00FF15C6.
; Pointer slot 88 in the contiguous +0x1972 table selects this entry.
; The screened +0x193E dispatcher scales D1.W by four at +0x1960 and
; loads the selected pointer at +0x1962. Its body remains unauthored.
;
; Shift the row word at $FFBD34 by three, add it as a signed word to
; $FFBF5E, then search eight bytes for D0.B. If found, mark that byte
; $FF and publish overlay state. The word comparison uses all of D0.W,
; independently of the byte comparison. The later +0x1324 helper is
; preserved; the final indexed byte store uses D0.W as left by that call.
; No inventory/item or other gameplay names are assumed for these fields.
; Immediate MOVE.W #0 and explicit widths preserve the original encoding.

        org     $00ff1562

row_word_bd34           equ     $00ffbd34
slot_rows_bf5e          equ     $00ffbf5e
overlay_flag_c415       equ     $00ffc415
overlay_flag_c414       equ     $00ffc414
state_word_cf98         equ     $00ffcf98
state_word_cf96         equ     $00ffcf96
index_helper            equ     $00ff1324
state_bytes_c8a0        equ     $00ffc8a0

srun_a_slot_mark_1562:
        move.w  row_word_bd34.l,d1
        lsl.w   #3,d1
        lea.l   slot_rows_bf5e.l,a1
        adda.w  d1,a1
        move.w  #7,d4
.slot_loop:
        cmp.b   (a1)+,d0
        beq.b   .found_slot
        dbra    d4,.slot_loop
        rts
.found_slot:
        move.b  #$ff,-1(a1)
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_c414.l
        move.w  #$0000,state_word_cf98.l
        cmpi.w  #4,d0
        bcs.b   .publish_word
        move.w  #1,state_word_cf98.l
.publish_word:
        lsl.w   #8,d0
        move.w  d0,state_word_cf96.l
        bsr.w   index_helper
        lea.l   state_bytes_c8a0.l,a2
        move.b  #6,$00(a2,d0.w)
        rts

srun_a_slot_mark_1562_end:
        ifne    srun_a_slot_mark_1562_end-$00ff15c6
        fail    "SRUN_A slot mark size/layout changed"
        endif
