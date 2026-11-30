; Shadowrun Sega CD -- SRUN_A.P script-selected slot insertion and setup
;
; Canonical [0x13C8,0x14E4), runtime $00FF13C8-$00FF14E4.
; Slot 87 of the +0x1972 pointer table, consumed by the screened +0x193E
; dispatcher's indexed pointer load at +0x1962. That dispatcher is preserved.
;
; Select an eight-byte row using the word at $FFBD34. D0.W below four
; writes its indexed byte directly. Other values search the last four slots
; for D0.B, return on a duplicate, then search for $FF and insert only if a
; free slot exists. The successful paths invoke preserved services and set
; a record's literal fields from a two-word table at +0x17DE.
;
; Helper effects are not inferred: D0 and A1 in the setup phase are the
; values left by the calls. D1/D2 word loads and subtraction leave their
; high halves intact before SWAP/ASR.L; the exact operations are retained.
; Gameplay, coordinate and resource meanings remain unnamed. MOVEM saves,
; immediate MOVE.W #0, explicit long addresses and BRA.W forms are deliberate.

        org     $00ff13c8

row_word_bd34           equ     $00ffbd34
slot_rows_bf5e          equ     $00ffbf5e
local_block             equ     $00ff14e4
pair_table              equ     $00ff17de
slot_service            equ     $00ff0e68
record_helper           equ     $00ff314e
index_helper            equ     $00ff1324
service_0e8c            equ     $00ff0e8c
service_0cd2            equ     $00ff0cd2
overlay_flag_c415       equ     $00ffc415
overlay_flag_c414       equ     $00ffc414
state_word_cf98         equ     $00ffcf98
state_word_cf96         equ     $00ffcf96

srun_a_slot_insert_13c8:
        move.w  row_word_bd34.l,d1
        lsl.w   #3,d1
        lea.l   slot_rows_bf5e.l,a1
        adda.w  d1,a1
        cmpi.w  #4,d0
        bcc.b   .check_overflow_slots
        move.b  d0,$00(a1,d0.w)
        bra.w   .publish_state

.check_overflow_slots:
        movem.l a1,-(sp)
        addq.l  #4,a1
        move.w  #3,d4
.duplicate_loop:
        cmp.b   (a1)+,d0
        beq.b   .already_present
        dbra    d4,.duplicate_loop
        bra.b   .find_empty_slot
.already_present:
        movem.l (sp)+,a1
        rts

.find_empty_slot:
        movem.l (sp)+,a1
        addq.l  #4,a1
        move.w  #3,d4
.empty_loop:
        cmpi.b  #$ff,(a1)+
        beq.b   .insert_slot
        dbra    d4,.empty_loop
        rts
.insert_slot:
        move.b  d0,-1(a1)

.publish_state:
        bsr.w   slot_service
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .set_fields
        rts
.set_fields:
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_c414.l
        move.w  #$0000,state_word_cf98.l
        move.w  #$0000,$002c(a1)
        cmpi.w  #4,d0
        bcs.b   .publish_word
        move.w  #1,state_word_cf98.l
        move.w  #1,$002c(a1)
.publish_word:
        move.w  d0,$004a(a1)
        lsl.w   #8,d0
        move.w  d0,state_word_cf96.l
        bsr.w   index_helper
        move.w  d0,$0048(a1)
        move.w  #$0060,$000a(a1)
        cmpi.w  #4,d0
        bcs.b   .load_pair
        move.w  #$01e0,$000a(a1)
.load_pair:
        move.w  #$0128,$000e(a1)
        lsl.w   #2,d0
        lea.l   pair_table.l,a2
        move.w  $00(a2,d0.w),d1
        move.w  $02(a2,d0.w),d2
        move.w  d1,$001e(a1)
        move.w  d2,$0020(a1)
        sub.w   $000a(a1),d1
        sub.w   $000e(a1),d2
        swap    d1
        swap    d2
        asr.l   #4,d1
        asr.l   #4,d2
        move.l  d1,$0012(a1)
        move.l  d2,$0016(a1)
        move.w  #$0100,$003a(a1)
        move.b  #$40,$0038(a1)
        move.w  $002c(a1),d0
        move.w  #$0300,$0008(a1)
        move.b  d0,$0009(a1)
        move.b  #3,$0006(a1)
        bsr.w   service_0e8c
        bsr.w   service_0cd2
        rts

srun_a_slot_insert_13c8_end:
        ifne    srun_a_slot_insert_13c8_end-$00ff14e4
        fail    "SRUN_A slot insertion size/layout changed"
        endif
