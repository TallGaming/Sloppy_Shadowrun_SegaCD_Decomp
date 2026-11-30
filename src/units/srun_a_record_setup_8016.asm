; Shadowrun Sega CD -- SRUN_A.P script-selected record setup
;
; Canonical [0x8016,0x8098), runtime $00FF8016-$00FF8098.
; Entry 22 of the +0x4F82 table, selected by the indexed script
; dispatchers at +0x1F8C/+0x1F9A. Preserved +0x314E receives the
; local block +0x8098; carry set returns before the field updates.
;
; With carry clear, store D0 as left by the helper in two A1-relative
; longs, transform D0 with separate SUBI/ADDI operations and publish it
; at $FFC3A6. Set overlay bytes and the listed literal record/state fields.
; Their gameplay/resource meanings are unverified. The final A0 save,
; temporary A1-to-A0 copy and restore are retained even though A0 is not
; used between the copy and restore. Do not fold the arithmetic or shorten
; the single-register MOVEM pair: the original encodings are intentional.

        org     $00ff8016

local_block             equ     $00ff8098
record_helper           equ     $00ff314e
state_long_c3a6         equ     $00ffc3a6
overlay_flag_c414       equ     $00ffc414
overlay_flag_c415       equ     $00ffc415
state_word_c938         equ     $00ffc938

srun_a_record_setup_8016:
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .set_fields
        rts
.set_fields:
        move.l  d0,$0034(a1)
        move.l  d0,$0030(a1)
        subi.l  #$00210000,d0
        addi.l  #$00090000,d0
        move.l  d0,state_long_c3a6.l
        move.b  #$ff,overlay_flag_c414.l
        move.b  #$ff,overlay_flag_c415.l
        move.w  #$e00c,$001e(a1)
        move.w  #$0330,$0020(a1)
        move.l  #$00224000,$003c(a1)
        move.w  #$000e,state_word_c938.l
        move.w  #$000b,$0026(a1)
        move.l  #$ff400000,$000e(a1)
        move.l  #$00004000,$0016(a1)
        move.w  #$0040,$002a(a1)
        move.b  #1,$0006(a1)
        movem.l a0,-(sp)
        movea.l a1,a0
        movem.l (sp)+,a0
        rts

srun_a_record_setup_8016_end:
        ifne    srun_a_record_setup_8016_end-$00ff8098
        fail    "SRUN_A record setup size/layout changed"
        endif
