; Shadowrun Sega CD -- SRUN_S.PRG table status handler at +0x0A96
;
; Canonical [0x0A96,0x0ABC), runtime $00010A96-$00010ABC (38 bytes).
; This target is referenced by entries 4/10 and 8/10 of the validated
; runtime-address table at file +0x0A0E. It passes local descriptor +0x0B44
; in A0, clears D1, loads the input pointer from shared slot $00080062 into
; A1, and calls preserved Sub-CPU helper $00005F16. Carry clear writes zero to
; status slot $0008005E; carry set writes $FFFF there. The distinct table
; slots, local descriptor and input/status path support inferred game-specific
; ownership. Neighboring handlers remain separate; the helper and downstream
; consumers are preserved. Runtime behavior and field meanings are unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00010a96

srun_s_status_descriptor    equ     $00010b44
srun_s_status_helper        equ     $00005f16
srun_s_status_input_pointer equ     $00080062
srun_s_status_output_word   equ     $0008005e

srun_s_table_status_handler_0a96:
        lea.l   srun_s_status_descriptor.l,a0
        clr.l   d1
        movea.l srun_s_status_input_pointer.l,a1
        jsr     srun_s_status_helper.w
        bcc.s   srun_s_table_status_success
        move.w  #$ffff,srun_s_status_output_word.l
        rts

srun_s_table_status_success:
        clr.w   srun_s_status_output_word.l
        rts

srun_s_table_status_handler_0a96_end:
        ifne    srun_s_table_status_handler_0a96_end-$00010abc
        fail    "SRUN_S table status handler size/layout changed"
        endif
