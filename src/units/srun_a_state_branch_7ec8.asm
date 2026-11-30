; Shadowrun Sega CD -- SRUN_A.P conditional state entry and continuation
;
; Canonical [0x7EC8,0x7F26), runtime $00FF7EC8-$00FF7F26.
; Entry 18 of the +0x4F82 table, reached by the indexed script dispatchers
; at +0x1F8C/+0x1F9A. The main entry's cold branch spans an embedded
; continuation at +0x7EFA; its address is explicitly passed to +0x314E.
; No direct call to that continuation was found and its execution was not
; observed. Both its bytes/signature and the main path's are unique.
;
; A zero word at $FFCF4C clears two words and returns. Otherwise pass the
; continuation address to preserved +0x314E, publish two bytes, clear two
; other words and return. No carry test follows this helper call.
; The separate referenced continuation calls +0x8CE8/+0x9082, copies one
; state word, writes $FFFE and tail-branches to preserved +0x320E.
; Field/service meanings remain unnamed. Explicit widths retain the bytes.

        org     $00ff7ec8

condition_word_cf4c     equ     $00ffcf4c
continuation_entry      equ     $00ff7efa
record_helper           equ     $00ff314e
service_8ce8            equ     $00ff8ce8
service_9082            equ     $00ff9082
continuation_exit       equ     $00ff320e
overlay_flag_c415       equ     $00ffc415
overlay_flag_c414       equ     $00ffc414
state_word_cfaa         equ     $00ffcfaa
state_word_ca66         equ     $00ffca66
state_word_cf56         equ     $00ffcf56
state_word_ced4         equ     $00ffced4
state_word_cfd8         equ     $00ffcfd8
state_word_c448         equ     $00ffc448

srun_a_state_branch_7ec8:
        tst.w   condition_word_cf4c.l
        beq.w   .clear_state
        lea.l   continuation_entry.l,a1
        bsr.w   record_helper
        move.b  #$ff,overlay_flag_c415.l
        move.b  #$ff,overlay_flag_c414.l
        clr.w   state_word_cfaa.l
        clr.w   state_word_ca66.l
        rts

.continuation:
        bsr.w   service_8ce8
        move.w  state_word_cf56.l,state_word_ced4.l
        bsr.w   service_9082
        move.w  #$fffe,state_word_cfd8.l
        bra.w   continuation_exit

.clear_state:
        clr.w   state_word_cfd8.l
        clr.w   state_word_c448.l
        rts

        ifne    .continuation-$00ff7efa
        fail    "SRUN_A continuation entry moved"
        endif
srun_a_state_branch_7ec8_end:
        ifne    srun_a_state_branch_7ec8_end-$00ff7f26
        fail    "SRUN_A state branch size/layout changed"
        endif
