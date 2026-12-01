; Shadowrun Sega CD -- SRUN_A.P three-byte selector state handler at +0x7052
;
; Canonical [0x7052,0x70A4), runtime $00FF7052-$00FF70A4. The complete
; 22-instruction body has one incoming call at +0x6EDC inside +0x66EC.
; Ghidra records +0x66EC as the caller and one incoming XREF for this entry.
; The caller entry is reached through the local indexed-dispatch table rooted
; at +0x4FC2. This routine maps the current word at $00FFcff4 through the
; adjacent byte table at +0x70A4, then scans three bytes beginning at
; $00FF6C03. If a byte maps to the current value, it replaces that byte with
; $00FFcff5. If no value matches, it fills the first zero byte with that
; replacement. If all three bytes are occupied by other values, it sets C.
; Caller +0x6EDC branches on C; the local state/update path supports an
; inferred game-specific classification. Field meanings and runtime behavior
; remain unknown.
;
; The exact 82-byte body and complete aligned instruction signature each
; occur once across the 46 hash-verified executable-bearing files.

        org     $00ff7052

current_selector_word equ $00ffcff4
selector_map          equ $00ff70a4
selector_record       equ $00ff6c02
replacement_selector equ $00ffcff5

srun_a_three_byte_selector_state_handler_7052:
        move.w  current_selector_word,d0
        lea     selector_map,a2
        move.b  (a2,d0.w),d1
        movea.l selector_record,a1
        addq.l  #1,a1
        move.w  #2,d6
        clr.w   d0

.compare_existing:
        move.b  (a1)+,d0
        cmp.b   (a2,d0.w),d1
        beq.s   .store_replacement
        dbf     d6,.compare_existing

        movea.l selector_record,a1
        addq.l  #1,a1
        move.w  #2,d6

.find_empty:
        tst.b   (a1)+
        beq.s   .store_replacement
        dbf     d6,.find_empty
        ori.w   #$0001,sr
        rts

.store_replacement:
        move.b  replacement_selector,-1(a1)
        andi.w  #$fffe,sr
        rts

srun_a_three_byte_selector_state_handler_7052_end:
        ifne    srun_a_three_byte_selector_state_handler_7052_end-$00ff70a4
        fail    "SRUN_A three-byte selector state handler size/layout changed"
        endif
