; Shadowrun Sega CD -- SRUN_M.PRG selection-record state handler at +0x4DD6
;
; Canonical [0x4DD6,0x4E36), runtime $00FF4DD6-$00FF4E36 (96 bytes).
; A local longword at +0x344C contains this overlay address. The consumer of
; that sparse pointer run was not recovered. The handler resolves local record
; +0x4E36 through preserved helper +0x5232. On success it checks global words
; $FFCF52/$FFCF50 and may clear $FFCF4C and set the record byte at +$2C. It
; computes record word +$0A as 2*($000F-$FFCF4C), writes $0100 at +$22 and
; byte $04 at +$2A, then raises global bytes $FFC414/$FFC415 to $FF. A failed
; lookup returns without these writes. This overlay-local record/global-state
; path supports inferred game-specific ownership; field and menu meanings are
; intentionally unnamed. The sparse pointer consumer and runtime behavior
; remain unobserved. Record data and the lookup helper stay outside this unit.
;
; Entry follows the terminal branches at +0x4DD2. The complete CFG ends at
; RTS +0x4E34; +0x4E36 begins a separately preserved handler.
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff4dd6

selection_record_base       equ     $00ff4e36
selection_record_lookup     equ     $00ff5232
selection_state_word_a      equ     $00ffcf52
selection_state_word_b      equ     $00ffcf50
selection_state_position    equ     $00ffcf4c
selection_global_flag_a     equ     $00ffc414
selection_global_flag_b     equ     $00ffc415

srun_m_selection_record_state_handler_4dd6:
        lea.l   selection_record_base.l,a1
        bsr.w   selection_record_lookup
        bcc.s   srun_m_selection_record_lookup_succeeded
        rts

srun_m_selection_record_lookup_succeeded:
        tst.w   selection_state_word_a.l
        bmi.s   srun_m_selection_record_check_state_word_b
        tst.w   selection_state_word_a.l
        beq.s   srun_m_selection_record_write_position

srun_m_selection_record_check_state_word_b:
        tst.w   selection_state_word_b.l
        beq.s   srun_m_selection_record_write_position
        clr.w   selection_state_position.l
        move.b  #$01,$2c(a1)

srun_m_selection_record_write_position:
        move.w  #$000f,d0
        sub.w   selection_state_position.l,d0
        lsl.w   #1,d0
        move.w  d0,$0a(a1)
        move.w  #$0100,$22(a1)
        move.b  #$04,$2a(a1)
        move.b  #$ff,selection_global_flag_a.l
        move.b  #$ff,selection_global_flag_b.l
        rts

srun_m_selection_record_state_handler_4dd6_end:
        ifne    srun_m_selection_record_state_handler_4dd6_end-$00ff4e36
        fail    "SRUN_M selection-record state handler size/layout changed"
        endif
