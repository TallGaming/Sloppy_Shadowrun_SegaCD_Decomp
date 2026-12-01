; Shadowrun Sega CD -- SRUN_A.P script service wrapper at +0xA350
;
; Canonical [0xA350,0xA3A6), runtime $00FFA350-$00FFA3A6. The Ghidra
; function body is 86 bytes and ends at RTS +0xA3A4; a separate callback
; entry begins at +0xA3A6. The sole incoming transfer is the JMP.L at +0x18E8
; in the matched, overlay-local script operand dispatcher +0x18C4. That path
; publishes the consumed operands and clears $FFCE2A before entering here.
;
; This wrapper registers its adjacent callback address through preserved
; helper +0x314E and returns immediately when that helper sets C. On success
; it sets $FFC414/$FFC415, invokes preserved helper +0x47BC twice with local
; descriptors +0xA990/+0xA9B0 and selectors 2/3, passes the callback pointer
; in A0 to preserved helper +0x2D04 while retaining A1, then calls the
; matched overlay-local field transfer at +0xA816. These local dispatch,
; callback, resource, and state paths support inferred game-specific
; ownership; helper semantics, field meanings, and runtime behavior remain
; unknown or unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur
; once across the 46 hash-verified executable-bearing files.

        org     $00ffa350

service_state_byte       equ     $00ffc3bc
ready_state_byte_0       equ     $00ffc414
ready_state_byte_1       equ     $00ffc415
callback_entry_a3a6      equ     $00ffa3a6
resource_descriptor_2    equ     $00ffa990
resource_descriptor_3    equ     $00ffa9b0
preserved_helper_314e    equ     $00ff314e
preserved_helper_47bc    equ     $00ff47bc
preserved_helper_2d04    equ     $00ff2d04
overlay_state_transfer_a816 equ $00ffa816

srun_a_script_service_wrapper_a350:
        move.b  #$0f,service_state_byte.l
        lea.l   callback_entry_a3a6.l,a1
        bsr.w   preserved_helper_314e
        bcc.s   .callback_ready
        rts

.callback_ready:
        move.b  #$ff,ready_state_byte_0.l
        move.b  #$ff,ready_state_byte_1.l
        lea.l   resource_descriptor_2.l,a2
        move.b  #$02,d0
        bsr.w   preserved_helper_47bc
        lea.l   resource_descriptor_3.l,a2
        move.b  #$03,d0
        bsr.w   preserved_helper_47bc
        movem.l a1,-(a7)
        movea.l a1,a0
        bsr.w   preserved_helper_2d04
        movem.l (a7)+,a1
        bsr.w   overlay_state_transfer_a816
        rts

srun_a_script_service_wrapper_a350_end:
        ifne    srun_a_script_service_wrapper_a350_end-$00ffa3a6
        fail    "SRUN_A script service wrapper size/layout changed"
        endif
