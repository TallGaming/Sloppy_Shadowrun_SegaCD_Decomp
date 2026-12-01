; Shadowrun Sega CD -- COM_61.P tagged record-parameter setup at +0xA4F2
;
; Canonical [0xA4F2,0xA538), 70 bytes / 14 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4D8 is entry 9 of twelve in
; [0xA4B4,0xA4E4), loaded through A3 at +0x8A74 and called at +0x8A78.
;
; Register preserved callback +0x8AD2, use returned A1 as A0 and call +0x4348.
; Set record words +$06=$A3C0 and +$22=$0100 and pointer +$34=$FF9EFC.
; Increment word $21AC10, call +0x91F6, set byte +$40 to 2 and copy word
; $FFBFE4 to record +$42, then call +0x4EAC/+0x3EFA and return.
;
; Local +0x81E4 indexes twenty-byte records through the pointer at $FFCEA6.
; Its +0x823A path loads $FFBFE4 from the record cursor when $FFCFD8 is
; clear; the neighboring bytes feed $FFC01E/$21AB9E/$21ABA0. This selected-
; record parameter and local dispatch/tag path support inferred game-specific
; ownership. Parameter lifecycle, field/payload/helper/event meanings and
; runtime remain unknown. Callback/helper bodies, the common data pointer
; target and every table/payload byte outside this unit remain preserved.

        org     $00ffa4f2

existing_callback_8ad2 equ     $00ff8ad2
existing_register_3be8 equ     $00ff3be8
existing_helper_4348   equ     $00ff4348
existing_data_9efc     equ     $00ff9efc
local_counter_ac10     equ     $0021ac10
existing_helper_91f6   equ     $00ff91f6
saved_word_bfe4        equ     $00ffbfe4
existing_helper_4eac   equ     $00ff4eac
existing_helper_3efa   equ     $00ff3efa

com_61_tagged_record_parameter_setup_a4f2:
        lea.l   existing_callback_8ad2.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_4348
        move.w  #$a3c0,$06(a0)
        move.w  #$0100,$22(a0)
        move.l  #existing_data_9efc,$34(a0)
        addq.w  #1,local_counter_ac10.l
        bsr.w   existing_helper_91f6
        move.b  #2,$40(a0)
        move.w  saved_word_bfe4.l,$42(a0)
        bsr.w   existing_helper_4eac
        bsr.w   existing_helper_3efa
        rts

com_61_tagged_record_parameter_setup_a4f2_end:
        ifne    com_61_tagged_record_parameter_setup_a4f2_end-$00ffa538
        fail    "COM_61 tagged record parameter setup size/layout changed"
        endif
