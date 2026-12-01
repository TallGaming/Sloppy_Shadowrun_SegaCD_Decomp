; Shadowrun Sega CD -- SRUN_M.PRG four-entry callback setup at +0x4A5C
;
; Canonical [0x4A5C,0x4AC2), 102 bytes / 24 M68000 instructions.
; Register the existing callback at +0x4AC2 through preserved +0x5232.
; On carry clear, set $FFCEB0 to one and preserve A0 around four calls to
; preserved +0x5C1C. Each call reloads A2 from $FFCE8E; D0's low byte is
; 0, 1, 2 or 3 and D1's low byte is two. Other register bits and helper
; side effects are left as originally encoded; no entry meanings are named.
;
; Sole BSR +0x48D2 lies in callback +0x47FE, registered by setup +0x47C0.
; That callback traverses local command table +0x4AD4 and descriptor table
; +0x4C50 and invokes this setup on its +0x48CA path. The registered +0x4AC2
; callback calls preserved +0x5E20, clears $FFCEB0 on carry clear and exits
; through +0x52F2. This local callback/command/data flow supports inferred
; game-specific ownership. Wider root, field/helper/data meanings and
; runtime remain unknown. All adjacent callback, helper and table bytes
; remain preserved. The one-register MOVEM forms retain the original width.
; Exact bytes and complete aligned signature each occur once across the
; 46 inventory-hash-verified executable-bearing files.

        org     $00ff4a5c

existing_callback_4ac2  equ     $00ff4ac2
existing_registration   equ     $00ff5232
callback_state_byte     equ     $00ffceb0
overlay_data_pointer    equ     $00ffce8e
existing_entry_setup    equ     $00ff5c1c
entry_setup_value       equ     $02

srun_m_four_entry_callback_setup_4a5c:
        lea.l   existing_callback_4ac2.l,a1
        bsr.w   existing_registration
        bcc.b   srun_m_four_entry_callback_setup_ready
        rts

srun_m_four_entry_callback_setup_ready:
        move.b  #1,callback_state_byte.l
        movem.l a0,-(sp)

        movea.l overlay_data_pointer.l,a2
        clr.b   d0
        move.b  #entry_setup_value,d1
        bsr.w   existing_entry_setup

        movea.l overlay_data_pointer.l,a2
        move.b  #1,d0
        move.b  #entry_setup_value,d1
        bsr.w   existing_entry_setup

        movea.l overlay_data_pointer.l,a2
        move.b  #2,d0
        move.b  #entry_setup_value,d1
        bsr.w   existing_entry_setup

        movea.l overlay_data_pointer.l,a2
        move.b  #3,d0
        move.b  #entry_setup_value,d1
        bsr.w   existing_entry_setup

        movem.l (sp)+,a0
        rts

srun_m_four_entry_callback_setup_4a5c_end:
        ifne    srun_m_four_entry_callback_setup_4a5c_end-$00ff4ac2
        fail    "SRUN_M four-entry callback setup size/layout changed"
        endif
