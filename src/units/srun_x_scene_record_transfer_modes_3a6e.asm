; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X scene record transfer modes
;
; Canonical identity: SRUN_X.P [0x3A6E, 0x3ACC), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF3A6E-$FF3ACC
; Entry evidence:     three clean local entry stubs at +0x3A6E, +0x3A7C and
;                     +0x3A8A. Each selects one of the local scene records at
;                     $21ABDA/$21ABDE and converges on the shared body at
;                     +0x3A94. No static incoming call or pointer to these
;                     entry stubs was identified in the executable corpus.
;
; The shared body clears transfer cursors, submits the selected record through
; the local routines at +0x3BFA, +0x3C48 and +0x3CC8, then returns. The three
; mode meanings and external entry mechanism remain unverified.

        org     $00ff3a6e

scene_record_primary_0021abda equ $21abda
scene_record_secondary_0021abde equ $21abde
scene_record_cursor_0021ac20 equ $21ac20
scene_record_cursor_aux_0021ac22 equ $21ac22
scene_record_field_0021abf0  equ $21abf0
scene_record_transfer_00ff3bfa equ $00ff3bfa
scene_record_transfer_mode_00ff3c48 equ $00ff3c48
scene_record_transfer_followup_00ff3cc8 equ $00ff3cc8
scene_record_mode_primary   equ 0
scene_record_mode_secondary_a equ 1
scene_record_mode_secondary_b equ 2
scene_record_transfer_mode  equ 4

srun_x_scene_record_transfer_mode_primary:
        movea.l (scene_record_primary_0021abda).l,a1
        move.w  #scene_record_mode_primary,d0
        bra.w   srun_x_scene_record_transfer_selected_record
srun_x_scene_record_transfer_mode_secondary_a:
        movea.l (scene_record_secondary_0021abde).l,a1
        move.w  #scene_record_mode_secondary_a,d0
        bra.w   srun_x_scene_record_transfer_selected_record
srun_x_scene_record_transfer_mode_secondary_b:
        movea.l (scene_record_secondary_0021abde).l,a1
        move.w  #scene_record_mode_secondary_b,d0
srun_x_scene_record_transfer_selected_record:
        clr.w   (scene_record_cursor_0021ac20).l
        clr.w   (scene_record_cursor_aux_0021ac22).l
        movem.l d0,-(a7)
        bsr.w   scene_record_transfer_00ff3bfa
        movem.l (a7)+,d0
        bsr.w   scene_record_transfer_mode_00ff3c48
        move.w  #$14,(scene_record_cursor_0021ac20).l
        move.w  #scene_record_transfer_mode,d0
        bsr.w   scene_record_transfer_mode_00ff3c48
        move.w  (scene_record_field_0021abf0).l,d0
        bsr.w   scene_record_transfer_followup_00ff3cc8
        rts

srun_x_scene_record_transfer_modes_end:
        ifne    srun_x_scene_record_transfer_modes_end-$00ff3acc
        fail    "SRUN_X scene record transfer modes size/layout changed"
        endif
