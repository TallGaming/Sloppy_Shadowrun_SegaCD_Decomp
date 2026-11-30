; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X scene snapshot dispatch
;
; Canonical identity: SRUN_X.P [0x39AA, 0x3A3A), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF39AA-$FF3A3A
; Entry evidence:     clean code-gap entry after the unconditional branch at
;                     +0x39A6. No static incoming call or absolute pointer to
;                     this entry was identified in the executable corpus.
;
; The routine restores a stacked D0 value into the state object's continuation
; field, calls +0x3D38, fills 2 KiB at $FFD800 with $44 bytes, and queues local
; transfer work through +0x3A3A. It then reads a word from the table at
; $FFCE9E, writes split fields and a derived pointer to the mailbox, signals
; bit 1 at $200000, and tail-dispatches through the continuation in $38(A0).
; The external entry mechanism and field meanings remain unknown.

        org     $00ff39aa

scene_continuation_field       equ $38
scene_continuation_dispatch    equ $2
scene_prepare_00ff3d38         equ $00ff3d38
scene_transfer_setup_00ff3a3a  equ $00ff3a3a
scene_state_table_00ffce9e     equ $00ffce9e
scene_fill_buffer_00ffd800     equ $00ffd800
scene_mailbox_pointer_0020000e equ $20000e
scene_mailbox_low_0020000c     equ $20000c
scene_mailbox_high_0020000a    equ $20000a
scene_mailbox_control_00200000 equ $200000
scene_mailbox_signal_bit       equ 1
scene_mailbox_kind_00200012    equ $200012
scene_mailbox_request          equ 2
scene_request_helper_00ff3236  equ $00ff3236
scene_command_helper_00ff2a4e equ $00ff2a4e
scene_state_delay_00ff2498    equ $00ff2498
scene_fill_value              equ $44444444
scene_fill_iterations         equ $1ff
scene_mailbox_destination_delta equ $c0200
scene_original_address_base   equ $200200
scene_request_code            equ $9500

srun_x_scene_snapshot_dispatch:
        movem.l (a7)+,d0
        move.l  d0,scene_continuation_field(a0)
        bsr.w   scene_prepare_00ff3d38
        lea.l   (scene_fill_buffer_00ffd800).l,a2
        move.w  #scene_fill_iterations,d0
        move.l  #scene_fill_value,d1
srun_x_scene_snapshot_fill_loop:
        move.l  d1,(a2)+
        dbra    d0,srun_x_scene_snapshot_fill_loop
        bsr.w   scene_transfer_setup_00ff3a3a
        bsr.w   scene_state_delay_00ff2498
        movea.l (scene_state_table_00ffce9e).l,a1
        movea.l (a1),a2
        move.w  (a2)+,d1
        suba.l  #scene_original_address_base,a2
        adda.l  #scene_mailbox_destination_delta,a2
        move.l  a2,(scene_mailbox_pointer_0020000e).l
        move.w  d1,d0
        andi.w  #$ff,d1
        move.w  d1,$ffcd8c.l
        move.w  d1,(scene_mailbox_low_0020000c).l
        lsr.w   #8,d0
        move.w  d0,$ffcd8a.l
        move.w  d0,(scene_mailbox_high_0020000a).l
        move.w  #scene_mailbox_request,(scene_mailbox_kind_00200012).l
        bset.b  #scene_mailbox_signal_bit,(scene_mailbox_control_00200000).l
        bsr.w   scene_request_helper_00ff3236
        move.w  #scene_request_code,d0
        bsr.w   scene_command_helper_00ff2a4e
        bsr.w   scene_state_delay_00ff2498
        movea.l scene_continuation_field(a0),a2
        move.l  a2,scene_continuation_dispatch(a0)
        jmp     (a2)

srun_x_scene_snapshot_dispatch_end:
        ifne    srun_x_scene_snapshot_dispatch_end-$00ff3a3a
        fail    "SRUN_X scene snapshot dispatch size/layout changed"
        endif
