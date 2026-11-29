; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG flag handshake
;
; Canonical identity: SRUN_S.PRG [0x00EE, 0x0124), LBA 82
; Runtime range:      $000100EE-$00010124 (Sub-CPU PRG load base $00010000)
; Entry evidence:     BSR.W from the local startup loop at file offset +0x00DC.
;
; The routine tests and updates bits 0 and 1 in the byte at $00FF8003, then
; returns once bit 1 reads clear. The address and bit operations are described
; literally; the hardware meaning of this byte is not established here.

        org     $000100ee

flag_byte_00ff8003 equ $00ff8003

startup_flag_handshake:
        btst.b  #1,(flag_byte_00ff8003).l
        bne.b   .check_bit_zero
        rts

.check_bit_zero:
        btst.b  #0,(flag_byte_00ff8003).l
        bne.b   .clear_bit_zero
        bset.b  #0,(flag_byte_00ff8003).l
        bra.w   .wait_for_bit_one_clear

.clear_bit_zero:
        bclr.b  #0,(flag_byte_00ff8003).l

.wait_for_bit_one_clear:
        btst.b  #1,(flag_byte_00ff8003).l
        bne.b   .wait_for_bit_one_clear
        rts

startup_flag_handshake_end:
        ifne    startup_flag_handshake_end-$00010124
        fail    "SRUN_S startup flag handshake size/layout changed"
        endif
