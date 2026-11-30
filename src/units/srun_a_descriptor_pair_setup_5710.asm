; Shadowrun Sega CD -- SRUN_A.P descriptor-pair setup at +0x5710
;
; Canonical [0x5710,0x5744), runtime $00FF5710-$00FF5744. The routine selects
; a source base at $00204404 plus the overlay word offset at $FFCEAC. When
; $FFCEAA equals one, it adds a $900-byte bank displacement. It registers
; descriptor slots 0 and 1 through the local +0x47BC helper, using adjacent
; $20-byte records, then returns. Five direct callers in nearby overlay
; action paths support game-specific ownership. The selector values and
; descriptor contents remain unnamed; runtime behavior is unobserved.
        org     $00ff5710

descriptor_register_47bc equ $00ff47bc

srun_a_descriptor_pair_setup_5710:
        lea.l   $00204404.l,a2
        adda.w  $00ffceac.l,a2
        cmpi.w  #$0001,$00ffceaa.l
        bne.b   .register_pair
        adda.l  #$00000900,a2

.register_pair:
        move.w  #$0000,d0
        bsr.w   descriptor_register_47bc
        adda.l  #$00000020,a2
        move.w  #$0001,d0
        bsr.w   descriptor_register_47bc
        rts

srun_a_descriptor_pair_setup_5710_end:
        ifne    srun_a_descriptor_pair_setup_5710_end-$00ff5744
        fail    "SRUN_A descriptor-pair setup size/layout changed"
        endif
