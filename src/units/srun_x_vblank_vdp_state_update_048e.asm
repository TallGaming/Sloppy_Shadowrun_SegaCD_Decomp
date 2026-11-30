; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X VBlank VDP state update
;
; Canonical identity: SRUN_X.P [0x048E, 0x04E2), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF048E-$FF04E2
; Entry evidence:     direct BSR.W call at +0x0340 from the local interrupt
;                     handler at +0x0320. The handler saves registers, runs
;                     several SRUN_X update routines and returns with RTE.
;
; The routine writes the $8B VDP register using shadow byte $FFC3EB, sends two
; words from $FFC44C/$FFC44E through the VDP data port after control command
; $40000010, writes control words $7800 and $0002, then sends two more words
; from $FFC49C/$FFC49E. The precise display roles of these shadows remain
; unknown; runtime behavior was not observed.

        org     $00ff048e

vdp_control_port_00c00004     equ $00c00004
vdp_data_port_00c00000        equ $00c00000
vdp_register_0b_prefix       equ $8b00
vdp_register_0b_shadow_00ffc3eb equ $00ffc3eb
vdp_data_shadow_00ffc44c      equ $00ffc44c
vdp_data_shadow_00ffc44e      equ $00ffc44e
vdp_control_command_40000010  equ $40000010
vdp_control_value_7800        equ $7800
vdp_control_value_0002        equ $0002
vdp_data_shadow_00ffc49c      equ $00ffc49c
vdp_data_shadow_00ffc49e      equ $00ffc49e

srun_x_vblank_vdp_state_update:
        move.w  #vdp_register_0b_prefix,d0
        move.b  (vdp_register_0b_shadow_00ffc3eb).l,d0
        move.w  d0,(vdp_control_port_00c00004).l
        move.l  #vdp_control_command_40000010,(vdp_control_port_00c00004).l
        move.w  (vdp_data_shadow_00ffc44c).l,(vdp_data_port_00c00000).l
        move.w  (vdp_data_shadow_00ffc44e).l,(vdp_data_port_00c00000).l
        move.w  #vdp_control_value_7800,(vdp_control_port_00c00004).l
        move.w  #vdp_control_value_0002,(vdp_control_port_00c00004).l
        move.w  (vdp_data_shadow_00ffc49c).l,(vdp_data_port_00c00000).l
        move.w  (vdp_data_shadow_00ffc49e).l,(vdp_data_port_00c00000).l
        rts

srun_x_vblank_vdp_state_update_end:
        ifne    srun_x_vblank_vdp_state_update_end-$00ff04e2
        fail    "SRUN_X VBlank VDP state update size/layout changed"
        endif
