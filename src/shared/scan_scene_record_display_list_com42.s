; Scan the COM_42 scene-record display list.
; COM_42.P [0x442C,0x44A0); 116 bytes in 6 game images.
; Scan the scene-record pool and call the existing record and output
; helpers. Matched scene logic uses the same game-record pool. Record
; and output bounds remain unproven.

        org     $00ff442c

scene_scan_control             equ     $00ffc064
scene_record_count             equ     $00ffc066
scene_scan_mode                equ     $00ffc069
scene_output_list              equ     $00ffc110
scene_record_state             equ     $00ffc6c8
scene_record_pool              equ     $00ffc800
scene_record_end               equ     $00ffdf80
prepare_scene_record_entries   equ     $00ff44ee
finish_scene_record_scan       equ     $00ff44a0

scan_scene_record_display_list_com42:
        ; Check the scene-scan state.
        tst.w     scene_record_count.l
        beq.w     scan_scene_record_display_list_com42_prepare_record_scan
        rts
scan_scene_record_display_list_com42_prepare_record_scan:
        lea.l     scene_record_pool.l,a0
        move.l    #$80,d1
        tst.w     scene_scan_control.l
        beq.w     scan_scene_record_display_list_com42_prepare_output_list
        lea.l     scene_record_end.l,a0
        moveq     #$80,d1
scan_scene_record_display_list_com42_prepare_output_list:
        ; Prepare the record output list.
        lea.l     scene_output_list.l,a1
        movea.l   scene_record_state.l,a2
        lea.l     scene_scan_mode.l,a4
        move.w    #$2f,d0
        move.w    #$1,d7
scan_scene_record_display_list_com42_next_record:
        ; Inspect the next scene record.
        btst.b    #$7,$6(a0)
        beq.w     scan_scene_record_display_list_com42_advance_record
        movem.l   d0-d1,-(a7)
        bsr.w     prepare_scene_record_entries
        movem.l   (a7)+,d0-d1
        cmpi.w    #$50,d7
        bcc.b     scan_scene_record_display_list_com42_finish_scan
scan_scene_record_display_list_com42_advance_record:
        adda.l    d1,a0
        dbra      d0,scan_scene_record_display_list_com42_next_record
scan_scene_record_display_list_com42_finish_scan:
        ; Finish the scene-record scan.
        bsr.w     finish_scene_record_scan
        lsl.w     #$2,d7
        move.w    d7,scene_record_count.l
        rts

scan_scene_record_display_list_com42_end:
        ifne    scan_scene_record_display_list_com42_end-scan_scene_record_display_list_com42-$74
        fail    "scan_scene_record_display_list_com42 size changed"
        endif
