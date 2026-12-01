; Shadowrun Sega CD -- COM_32.P local sequence-task setup at +0xA558
;
; Canonical [0xA558,0xA588), 48 bytes / 11 M68000 instructions.
; Main-CPU overlay base $FF0000. Entry 9 at +0xA4D8 contains $FFA558
; in the table [0xA4B4,0xA4DC). The +0x8A5C loop reads byte +$01(A2),
; scales it and calls the table-selected A3 at +0x8A78. Entry 8 invokes
; separately maintained +0xA512 through the same local dispatch path.
;
; Register preserved callback +0xA588 through +0x3BE8, then use the returned
; A1 as the record in A0. After three preserved setup calls, clear byte +$09,
; set word +$22 to $0100, install the preserved local payload +0xA58E at
; longword +$34, and call preserved +0x3E10. Callback +0xA588 calls +0x3E3C.
;
; The local dispatch/record/payload path supports inferred game-specific
; ownership. Payload/field/helper/event meanings and runtime remain unknown.
; All helpers, callback, input table and payload bytes remain preserved.

        org     $00ffa558

existing_callback_a588 equ     $00ffa588
existing_register_3be8 equ     $00ff3be8
existing_helper_43ac   equ     $00ff43ac
existing_helper_4eac   equ     $00ff4eac
existing_helper_4e6a   equ     $00ff4e6a
existing_payload_a58e  equ     $00ffa58e
existing_helper_3e10   equ     $00ff3e10

com_32_local_sequence_task_setup_a558:
        lea.l   existing_callback_a588.l,a1
        bsr.w   existing_register_3be8
        movea.l a1,a0
        bsr.w   existing_helper_43ac
        bsr.w   existing_helper_4eac
        bsr.w   existing_helper_4e6a
        clr.b   $09(a0)
        move.w  #$0100,$22(a0)
        move.l  #existing_payload_a58e,$34(a0)
        bsr.w   existing_helper_3e10
        rts

com_32_local_sequence_task_setup_a558_end:
        ifne    com_32_local_sequence_task_setup_a558_end-$00ffa588
        fail    "COM_32 local sequence task setup size/layout changed"
        endif
