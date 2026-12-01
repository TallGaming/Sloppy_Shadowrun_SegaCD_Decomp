; Shadowrun Sega CD -- COM_41.P flagged record-task setup at +0xA500
;
; Canonical [0xA500,0xA548), 72 bytes / 14 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4D0 is entry 7 of eight in
; [0xA4B4,0xA4D4), loaded through A3 at +0x8A74 and called at +0x8A78.
;
; Register preserved callback +0xA548 and use returned A1 as A0. After
; preserved +0x4348, write record words +$06=$A3C0 and +$22=$0100, install
; local payload +0xA562 at longword +$34, and write 10 to bytes +$78/+$79.
; Increment the word at $21AC10, call preserved +0x3EFA/+0x91F6 and set
; $FFCEB1 to 1. The callback tests this flag; on zero it sets record +$40
; to 3 and installs continuation +0x8AD2 at +$02.
;
; This local dispatch/record/payload/flag path supports inferred game-specific
; ownership. Record/field/payload/helper/event meanings, full flag lifecycle
; and runtime remain unknown. Preserve all helpers, callback, payload and table.

        org     $00ffa500

existing_callback_a548 equ     $00ffa548
existing_register_3be8 equ     $00ff3be8
existing_helper_4348   equ     $00ff4348
existing_payload_a562  equ     $00ffa562
local_counter_ac10     equ     $0021ac10
existing_helper_3efa   equ     $00ff3efa
existing_helper_91f6   equ     $00ff91f6
local_flag_ceb1        equ     $00ffceb1

com_41_flagged_record_task_setup_a500:
        lea.l   existing_callback_a548.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_4348
        move.w  #$a3c0,$06(a0)
        move.w  #$0100,$22(a0)
        move.l  #existing_payload_a562,$34(a0)
        move.b  #10,$78(a0)
        move.b  #10,$79(a0)
        addq.w  #1,local_counter_ac10.l
        bsr.w   existing_helper_3efa
        bsr.w   existing_helper_91f6
        move.b  #1,local_flag_ceb1.l
        rts

com_41_flagged_record_task_setup_a500_end:
        ifne    com_41_flagged_record_task_setup_a500_end-$00ffa548
        fail    "COM_41 flagged record task setup size/layout changed"
        endif
