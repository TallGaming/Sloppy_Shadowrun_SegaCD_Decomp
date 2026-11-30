; Shadowrun (Sega CD, Compile, 1996) -- COM_32 periodic action-task setup
;
; Canonical identity: COM_32.P [0xA512, 0xA53A), LBA 3994
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FFA512-$FFA53A
; Entry evidence:     pointer-table entry 8 at file offset 0xA4D4 contains
;                     $FFA512. The table [0xA4B4,0xA4DC) is indexed by the
;                     byte at $01(A2) and called indirectly at +0x8A6E-$8A78.
;
; The routine passes local callback +0xA53A to +0x3BE8, uses returned A1 as
; A0, calls local helpers +0x43AC, +0x4EAC and +0x4E6A, clears byte $09(A0),
; sets word $22(A0) to $0800, calls +0x3E10, and returns. The nearby callback
; decrements byte $22(A0) and calls a local helper when that byte reaches zero.
; Field and callback semantics remain unverified.

        org     $00ffa512

com32_action_callback_00ffa53a equ $00ffa53a
com32_action_helper_00ff3be8  equ $00ff3be8
com32_action_helper_00ff43ac  equ $00ff43ac
com32_action_helper_00ff4eac  equ $00ff4eac
com32_action_helper_00ff4e6a  equ $00ff4e6a
com32_action_helper_00ff3e10  equ $00ff3e10
com32_action_byte_offset      equ $09
com32_action_word_offset      equ $22
com32_action_byte_value       equ $00
com32_action_word_value       equ $0800

com32_periodic_action_task_setup:
        lea.l   (com32_action_callback_00ffa53a).l,a1
        bsr.w   com32_action_helper_00ff3be8
        movea.l a1,a0
        bsr.w   com32_action_helper_00ff43ac
        bsr.w   com32_action_helper_00ff4eac
        bsr.w   com32_action_helper_00ff4e6a
        clr.b   com32_action_byte_offset(a0)
        move.w  #com32_action_word_value,com32_action_word_offset(a0)
        bsr.w   com32_action_helper_00ff3e10
        rts

com32_periodic_action_task_setup_end:
        ifne    com32_periodic_action_task_setup_end-$00ffa53a
        fail    "COM_32 periodic action-task setup size/layout changed"
        endif
