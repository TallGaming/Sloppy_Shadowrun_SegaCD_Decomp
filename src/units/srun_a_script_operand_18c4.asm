; Shadowrun (Sega CD, Compile, 1996) -- SRUN_A.P script operand dispatcher
;
; Canonical identity: SRUN_A.P [0x18C4, 0x1910), LBA 3682
; Runtime range:      $00FF18C4-$00FF1910 (overlay load base $00FF0000)
; Entry evidence:     state table at SRUN_A.P file offset $1972; entries
;                     $00FF18C4 and $00FF18EE are dispatched indirectly, so
;                     the routine is not reachable from the direct-call CFG.
;
; Both entry points read operands from the packed script stream whose cursor
; lives at $FFC40C, advance that cursor, and then tail-jump into engine code.
; The first path stores the two operands it consumes; the second forms an
; absolute pointer from one word operand. Names describe operand structure
; only; script semantics remain unverified. The trailing RTS at $FF190E is
; retained because it is inside the reviewed range, but neither path reaches
; it: both end in an unconditional tail jump.

        org     $00ff18c4

script_cursor           equ     $00ffc40c
script_operand_word     equ     $00ffcf3c
script_operand_long     equ     $00ffcf40
script_word_state       equ     $00ffce2a
tail_service_a          equ     $00ffa350
tail_service_b          equ     $00ff4fde
pointer_base_word_ram   equ     $00042000

; Path A: consume a word operand into the high half of D0 (the incoming low
; half is discarded by the SWAP), consume a long operand, publish both, clear
; one word of script state, and continue in the engine dispatcher.
script_operand_pair:
        movea.l (script_cursor).l,a0
        swap    d0
        move.w  (a0)+,d0
        move.l  (a0)+,d1
        move.l  a0,(script_cursor).l
        move.l  d0,(script_operand_word).l
        move.l  d1,(script_operand_long).l
        clr.w   (script_word_state).l
        jmp     tail_service_a.l

; Path B: consume one word operand, form an absolute pointer in A2 and
; continue in the engine service. ANDI.L is redundant after MOVE.W but is the
; observed encoding, so it is written literally.
script_word_pointer:
        movea.l (script_cursor).l,a0
        move.w  (a0)+,d1
        andi.l  #$0000ffff,d1
        addi.l  #pointer_base_word_ram,d1
        movea.l d1,a2
        move.l  a0,(script_cursor).l
        bra.w   tail_service_b
        rts                             ; present in the range, unreachable from
                                        ; either path (both tail-jump)

script_operand_dispatch_end:
        ifne    script_operand_dispatch_end-$00ff1910
        fail    "SRUN_A script operand dispatcher size/layout changed"
        endif
