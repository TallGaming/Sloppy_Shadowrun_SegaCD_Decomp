; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X scene buffer record transfer
;
; Canonical identity: SRUN_X.P [0x3BFA, 0x3C40), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF3BFA-$FF3C40
; Entry evidence:     direct BSR.W callers at +0x3AA4, +0x3B30, +0x3B42,
;                     +0x3B90 and +0x3BA2. Two call paths load A1 from the
;                     local records at $21ABDA and $21ABDE.
;
; The routine uses the byte at $40(A1) to select a buffer region at
; $212800 + ($40(A1)-1)*$280, calls local helper +0x3D1C, then indexes the
; mapping bytes at +0x3C40. It advances the transfer cursor at $21AC20 and
; records a transfer through +0x277E. The record's display meaning is unknown.

        org     $00ff3bfa

scene_record_selector_offset   equ $40
scene_buffer_base              equ $212800
scene_buffer_record_stride     equ $280
scene_buffer_mapping_00ff3c40  equ $00ff3c40
scene_transfer_cursor_0021ac20 equ $21ac20
scene_transfer_prepare_00ff3d1c equ $00ff3d1c
scene_transfer_queue_00ff277e  equ $00ff277e
scene_transfer_mapping_shift   equ 6

srun_x_scene_buffer_record_transfer:
        movem.l a1,-(a7)
        clr.w   d0
        move.b  scene_record_selector_offset(a1),d0
        subq.w  #1,d0
        move.w  d0,d2
        mulu.w  #scene_buffer_record_stride,d0
        addi.l  #scene_buffer_base,d0
        movea.l d0,a1
        bsr.w   scene_transfer_prepare_00ff3d1c
        lea.l   (scene_buffer_mapping_00ff3c40).l,a2
        clr.w   d1
        move.b  (a2,d2.w),d1
        move.w  (scene_transfer_cursor_0021ac20).l,d3
        add.w   d1,d3
        add.w   d1,d3
        move.w  d3,(scene_transfer_cursor_0021ac20).l
        lsl.w   #scene_transfer_mapping_shift,d1
        bsr.w   scene_transfer_queue_00ff277e
        movem.l (a7)+,a1
        rts

srun_x_scene_buffer_record_transfer_end:
        ifne    srun_x_scene_buffer_record_transfer_end-$00ff3c40
        fail    "SRUN_X scene buffer record transfer size/layout changed"
        endif
