; Shadowrun Sega CD -- COM_65.P record-parameter byte setup at +0xA4E4
;
; Canonical [0xA4E4,0xA536), 82 bytes / 16 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4C8 is entry 4 of eight in
; [0xA4B8,0xA4D8), loaded through A3 at +0x8A74 and called at +0x8A78.
;
; Register preserved callback +0x8AD2 and use returned A1 as A0. After
; +0x4348, copy bytes $FFBFE4/$FFBFE5 separately to record +$42/+$43.
; Set words +$06=$A3C0 and +$22=$0100 and pointer +$34=$FF9EFC; call
; +0x4EAC/+0x4FCA/+0x4FF4, set word $21AC10 to 1, and call +0x91F6/
; +0x3EFA. Retain the original byte access widths and ordering.
;
; Local +0x81E4 indexes twenty-byte records through $FFCEA6. Its +0x823A
; path reads a record word into $FFBFE4, following bytes copied to $FFC01E
; and words $21AB9E/$21ABA0. This local dispatch/input-word/record/counter
; path supports inferred game-specific ownership. Parameter lifecycle and
; field/payload/helper/event meanings and runtime remain unknown. Callback,
; helpers, pointed data and every table/payload byte remain preserved.

        org     $00ffa4e4

existing_callback_8ad2 equ     $00ff8ad2
existing_register_3be8 equ     $00ff3be8
existing_helper_4348   equ     $00ff4348
saved_byte_bfe4        equ     $00ffbfe4
saved_byte_bfe5        equ     $00ffbfe5
existing_data_9efc     equ     $00ff9efc
existing_helper_4eac   equ     $00ff4eac
existing_helper_4fca   equ     $00ff4fca
existing_helper_4ff4   equ     $00ff4ff4
local_counter_ac10     equ     $0021ac10
existing_helper_91f6   equ     $00ff91f6
existing_helper_3efa   equ     $00ff3efa

com_65_record_parameter_byte_setup_a4e4:
        lea.l   existing_callback_8ad2.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_4348
        move.b  saved_byte_bfe4.l,$42(a0)
        move.b  saved_byte_bfe5.l,$43(a0)
        move.w  #$a3c0,$06(a0)
        move.w  #$0100,$22(a0)
        move.l  #existing_data_9efc,$34(a0)
        bsr.w   existing_helper_4eac
        bsr.w   existing_helper_4fca
        bsr.w   existing_helper_4ff4
        move.w  #1,local_counter_ac10.l
        bsr.w   existing_helper_91f6
        bsr.w   existing_helper_3efa
        rts

com_65_record_parameter_byte_setup_a4e4_end:
        ifne    com_65_record_parameter_byte_setup_a4e4_end-$00ffa536
        fail    "COM_65 record parameter byte setup size/layout changed"
        endif
