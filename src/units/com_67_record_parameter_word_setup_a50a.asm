; Shadowrun Sega CD -- COM_67.P record-parameter word setup at +0xA50A
;
; Canonical [0xA50A,0xA54A), 64 bytes / 13 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4D8 is entry 8 of nine in
; [0xA4B8,0xA4DC), loaded through A3 at +0x8A74 and called at +0x8A78.
;
; Register preserved callback +0x8AD2 through +0x3BE8 and use returned A1
; as A0. Call +0x4348; set record words +$06=$A3C0 and +$22=$0100 and
; pointer +$34=$FF9EFC. Copy word $FFBFE4 to record +$42, call +0x4EAC,
; increment word $21AC10, then call +0x91F6/+0x3EFA and return.
;
; Local +0x81E4 indexes twenty-byte records through $FFCEA6. Its +0x823A
; path supplies $FFBFE4 from a selected record after loading nearby input
; bytes into $FFC01E/$21AB9E/$21ABA0. This local dispatch/input-word/
; record/counter path supports inferred game-specific ownership. Parameter
; lifecycle and field/payload/helper/event meanings and runtime remain unknown.
; Preserve callback/helpers, pointed data and every byte outside this wrapper.

        org     $00ffa50a

existing_callback_8ad2 equ     $00ff8ad2
existing_register_3be8 equ     $00ff3be8
existing_helper_4348   equ     $00ff4348
existing_data_9efc     equ     $00ff9efc
saved_word_bfe4        equ     $00ffbfe4
existing_helper_4eac   equ     $00ff4eac
local_counter_ac10     equ     $0021ac10
existing_helper_91f6   equ     $00ff91f6
existing_helper_3efa   equ     $00ff3efa

com_67_record_parameter_word_setup_a50a:
        lea.l   existing_callback_8ad2.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_4348
        move.w  #$a3c0,$06(a0)
        move.w  #$0100,$22(a0)
        move.l  #existing_data_9efc,$34(a0)
        move.w  saved_word_bfe4.l,$42(a0)
        bsr.w   existing_helper_4eac
        addq.w  #1,local_counter_ac10.l
        bsr.w   existing_helper_91f6
        bsr.w   existing_helper_3efa
        rts

com_67_record_parameter_word_setup_a50a_end:
        ifne    com_67_record_parameter_word_setup_a50a_end-$00ffa54a
        fail    "COM_67 record parameter word setup size/layout changed"
        endif
