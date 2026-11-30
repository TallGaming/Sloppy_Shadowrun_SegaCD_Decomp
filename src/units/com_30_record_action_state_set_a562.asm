; Shadowrun (Sega CD, Compile, 1996) -- COM_30 record action state set
;
; Canonical identity: COM_30.P [0xA562, 0xA586), LBA 3946
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FFA562-$FFA586
; Entry evidence:     pointer-table entry 13 at file offset 0xA4E8 contains
;                     $FFA562. The table [0xA4B4,0xA4EC) is indexed by the
;                     byte at $01(A2) and called indirectly at +0x8A6E-$8A78.
;
; This entry passes local RTS stub +0xA560 to +0x3BE8, treats its returned A1
; as A0, calls local helpers +0x43AC, +0x4EAC, and +0x4E6A, sets byte $09(A0)
; to 1, then calls +0x3E10. The meanings of the helper calls and object field
; remain unverified.

        org     $00ffa562

com30_action_setup_stub_00ffa560 equ $00ffa560
com30_action_helper_00ff3be8     equ $00ff3be8
com30_action_helper_00ff43ac     equ $00ff43ac
com30_action_helper_00ff4eac     equ $00ff4eac
com30_action_helper_00ff4e6a     equ $00ff4e6a
com30_action_helper_00ff3e10     equ $00ff3e10
com30_action_field_offset        equ $09
com30_action_field_set_value      equ $01

com30_record_action_state_set:
        lea.l   (com30_action_setup_stub_00ffa560).l,a1
        bsr.w   com30_action_helper_00ff3be8
        movea.l a1,a0
        bsr.w   com30_action_helper_00ff43ac
        bsr.w   com30_action_helper_00ff4eac
        bsr.w   com30_action_helper_00ff4e6a
        move.b  #com30_action_field_set_value,com30_action_field_offset(a0)
        bsr.w   com30_action_helper_00ff3e10
        rts

com30_record_action_state_set_end:
        ifne    com30_record_action_state_set_end-$00ffa586
        fail    "COM_30 record action state set size/layout changed"
        endif
