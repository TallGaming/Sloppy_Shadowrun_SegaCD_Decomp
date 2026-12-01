; Shadowrun Sega CD -- COM_34.P record-continuation handoff at +0xA544
;
; Canonical [0xA544,0xA598), 84 bytes / 15 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4A6 is entry 16 of eighteen
; in [0xA466,0xA4AE). Dispatchers +0x1BF8/+0x1C06 load the table-selected
; A2 and JMP through it; the second also consumes a longword script operand.
;
; Register preserved callback +0xA598 and set $FFC415/$FFC414 to $FF.
; Call preserved +0x64A8 with D0.w=1, use returned D0 as A2 and publish it
; at $21ABD4/$21ABDA. Copy longword +$02(A2) to +$30(A1), then install
; preserved continuation +0xA68E at +$02(A2). Clear byte +$7C(A2), copy
; $FFCFE0 to +$7F(A2), and set word $21ABEC to 1.
;
; Maintained +0xA4F2 publishes $FFCFE0. Preserved callback +0xA598 reads
; $21ABDA and accesses the selected record's +$7C field. This local dispatch,
; record/continuation and publication path supports inferred game-specific
; ownership. Record/field/helper/event meanings and runtime remain unknown.
; Preserve every helper, callback, continuation and input-table byte.

        org     $00ffa544

existing_callback_a598 equ     $00ffa598
existing_register_3be8 equ     $00ff3be8
script_status_415      equ     $00ffc415
script_status_414      equ     $00ffc414
existing_lookup_64a8   equ     $00ff64a8
published_pointer_abd4 equ     $0021abd4
published_pointer_abda equ     $0021abda
existing_resume_a68e   equ     $00ffa68e
published_byte_cfe0    equ     $00ffcfe0
local_word_abec        equ     $0021abec

com_34_record_continuation_handoff_a544:
        lea.l   existing_callback_a598.l,a1
        bsr.w   existing_register_3be8
        move.b  #$ff,script_status_415.l
        move.b  #$ff,script_status_414.l
        move.w  #1,d0
        bsr.w   existing_lookup_64a8
        movea.l d0,a2
        move.l  d0,published_pointer_abd4.l
        move.l  d0,published_pointer_abda.l
        move.l  $02(a2),$30(a1)
        move.l  #existing_resume_a68e,$02(a2)
        clr.b   $7c(a2)
        move.b  published_byte_cfe0.l,$7f(a2)
        move.w  #1,local_word_abec.l
        rts

com_34_record_continuation_handoff_a544_end:
        ifne    com_34_record_continuation_handoff_a544_end-$00ffa598
        fail    "COM_34 record continuation handoff size/layout changed"
        endif
