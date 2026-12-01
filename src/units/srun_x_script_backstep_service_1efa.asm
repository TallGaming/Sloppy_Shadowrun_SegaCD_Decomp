; Shadowrun Sega CD -- SRUN_X.P script-backstep service at +0x1EFA
;
; Canonical [0x1EFA,0x1F1E), 36 bytes / seven M68000 instructions.
; Main-CPU overlay base $FF0000. Subtract two from the saved script cursor,
; set $FFC415 to $FF, load A2 from $FFCF78 and call preserved +0x2F2E with
; D0's low byte equal to one. Set D0's low word to $8400 and tail-branch
; to preserved service entry +0x2A4E. Other D0 bits follow the original code.
;
; Canonical pointer +0x179A is entry 54 in [0x16C2,0x17BE). Consumer
; +0x16A0 fetches a command and argument through $FFC40C, scales the command
; by four and calls through that table at +0x16B6. It tests $FFC415 before
; continuing. Maintained +0x1A8A/+0x1F1E use the same cursor/status protocol.
; This local script/state/service path supports inferred game-specific
; ownership. Pointer, helper, flag and event meanings and runtime remain
; unknown. All helper bodies and table bytes remain preserved.
; Exact bytes and complete aligned signature each occur once across the
; 46 hash-verified executables. Explicit widths retain canonical encodings.

        org     $00ff1efa

script_cursor           equ     $00ffc40c
script_status_byte      equ     $00ffc415
service_input_pointer   equ     $00ffcf78
existing_dispatch_2f2e  equ     $00ff2f2e
existing_tail_2a4e      equ     $00ff2a4e
helper_argument_byte    equ     $01
tail_argument_word      equ     $8400

srun_x_script_backstep_service_1efa:
        subq.l  #2,script_cursor.l
        move.b  #$ff,script_status_byte.l
        movea.l service_input_pointer.l,a2
        move.b  #helper_argument_byte,d0
        bsr.w   existing_dispatch_2f2e
        move.w  #tail_argument_word,d0
        bra.w   existing_tail_2a4e

srun_x_script_backstep_service_1efa_end:
        ifne    srun_x_script_backstep_service_1efa_end-$00ff1f1e
        fail    "SRUN_X script-backstep service size/layout changed"
        endif
