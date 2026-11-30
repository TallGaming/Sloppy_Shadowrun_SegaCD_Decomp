; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X mailbox script command
;
; Canonical identity: SRUN_X.P [0x1A8A, 0x1AC8), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF1A8A-$FF1AC8
; Entry evidence:     validated pointer table [0x16C2,0x17BE), entry 8/63.
;
; This handler waits for status bit 0 at $A1200F to clear, writes incoming D0
; to the word at $200002, reads one word and one longword from the cursor at
; $FFC40C, advances that cursor, and sets bit 0 at $200000. It then calls the
; local routines at +0x321C, +0x322A and +0x3202 according to the returned D0
; value. The mailbox protocol and command meanings are not established.

        org     $00ff1a8a

mailbox_status_00a1200f        equ $00a1200f
script_cursor_00ffc40c         equ $00ffc40c
mailbox_control_00200000       equ $00200000
mailbox_command_00200002       equ $00200002
mailbox_payload_00200006       equ $00200006
mailbox_dispatch_00ff321c      equ $00ff321c
mailbox_followup_00ff322a      equ $00ff322a
mailbox_complete_00ff3202      equ $00ff3202
mailbox_ready_bit              equ 0

srun_x_mailbox_script_command:
.wait_until_ready:
        btst.b  #mailbox_ready_bit,(mailbox_status_00a1200f).l
        bne.b   .wait_until_ready
        movea.l (script_cursor_00ffc40c).l,a0
        move.w  d0,(mailbox_command_00200002).l
        move.w  (a0)+,d0
        move.l  (a0)+,(mailbox_payload_00200006).l
        move.l  a0,(script_cursor_00ffc40c).l
        bset.b  #mailbox_ready_bit,(mailbox_control_00200000).l
        bsr.w   mailbox_dispatch_00ff321c
        tst.w   d0
        bne.b   .done
        bsr.w   mailbox_followup_00ff322a
        bsr.w   mailbox_complete_00ff3202
.done:
        rts

srun_x_mailbox_script_command_end:
        ifne    srun_x_mailbox_script_command_end-$00ff1ac8
        fail    "SRUN_X mailbox script command size/layout changed"
        endif
