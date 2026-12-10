; Choose and initialize one of two scene-grid target records. Copy grid
; coordinates from the current record, call the matched scene-grid setup
; helper, and leave external callbacks intact. The source reserves both gaps
; between its three code ranges.
;
; COM_42.P file+$a5f4; 192 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ffa5f4

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_3608           equ     $00ff3608
existing_prepare_record_search_scene_grid_59c6 equ     $00ff59c6
existing_helper_639e           equ     $00ff639e


; Entry.
setup_scene_grid_target_com42:
        cmpi.w    #$4,$ffc4cc.l
        bne.b     setup_scene_grid_target_com42_setup_first_target
        move.w    #$0,$ffc478.l
        bra.w     setup_scene_grid_target_com42_setup_second_target

        ds.b    16              ; Reserve the gap; its original bytes are preserved.


; Setup first target.
setup_scene_grid_target_com42_setup_first_target:
        lea.l     $ffa6f0.l,a1
        bsr.w     existing_helper_3608
        bcc.b     setup_scene_grid_target_com42_initialize_first_target
        rts

; Initialize first target.
setup_scene_grid_target_com42_initialize_first_target:
        move.l    a0,$30(a1)
        move.b    #$ff,task_motion_flag(a0)
        move.b    $75(a0),d0
        move.b    $76(a0),d1
        move.b    d0,$75(a1)
        move.b    d1,$76(a1)
        move.b    #$a3,$6(a1)
        clr.b     $8(a1)
        move.w    $ffc4cc.l,d0
        subq.w    #$1,d0
        move.b    $ffa684(pc,d0.w),$9(a1)
        lsl.w     #$1,d0
        move.w    d0,d1
        lsl.w     #$2,d0
        add.w     d1,d0
        lea.l     $ffa688.l,a2
        adda.w    d0,a2
        move.l    a2,$34(a1)
        move.w    #$100,$22(a1)
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     existing_helper_639e
        movem.l   (a7)+,a0
        rts

        ds.b    44              ; Reserve the gap; its original bytes are preserved.


; Setup second target.
setup_scene_grid_target_com42_setup_second_target:
        lea.l     $ffa940.l,a1
        bsr.w     existing_helper_3608
        bcc.b     setup_scene_grid_target_com42_initialize_second_target
        rts

; Initialize second target.
setup_scene_grid_target_com42_initialize_second_target:
        move.l    a0,$30(a1)
        move.b    #$ff,task_motion_flag(a0)
        move.b    $75(a0),d0
        move.b    $76(a0),d1
        move.b    $50(a0),d2
        move.b    d0,$75(a1)
        move.b    d1,$76(a1)
        move.b    d2,$50(a1)
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     existing_prepare_record_search_scene_grid_59c6
        movem.l   (a7)+,a0
        rts
