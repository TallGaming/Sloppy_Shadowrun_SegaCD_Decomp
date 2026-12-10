; Create a record-linked grid display. This COM_50 variant copies selected-
; record position and grid coordinates, then calls the maintained coordinate
; and display-slot helpers. A mapped internal entry continues configuration.
;
; COM_50.P file+$a2b6; 114 code bytes.
; Each mapped entry and internal branch target has a named label.
; External helper bodies and data remain separate.

        org     $00ffa2b6

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
existing_helper_3c38           equ     $00ff3c38
existing_helper_8fe6           equ     $00ff8fe6
existing_com_50_select_record_display_slot_a098_a098 equ     $00ffa098
existing_copy_record_grid_coordinates_a376 equ     $00ffa376
existing_helper_a388           equ     $00ffa388


; Entry.
setup_record_grid_display_com50:
        lea.l     $ffa29a.l,a1
        bsr.w     existing_helper_3c38
        bcc.b     setup_record_grid_display_com50_initialize_allocated_record
        rts

; Initialize allocated record.
setup_record_grid_display_com50_initialize_allocated_record:
        move.l    a0,$30(a1)
        move.b    #$ff,task_motion_flag(a0)
        movea.l   $21abde.l,a2
        move.w    $a(a2),$a(a1)
        move.w    $e(a2),$e(a1)
        move.w    $42(a2),$42(a1)
        move.w    #$83,$8(a1)
        move.l    #$ffa48a,$34(a1)
        move.w    #$33,d0
        bsr.w     existing_helper_8fe6

; Configure grid display.
setup_record_grid_display_com50_configure_grid_display:
        move.w    #$100,$22(a1)
        bsr.w     existing_copy_record_grid_coordinates_a376
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     existing_helper_a388
        move.b    #$a0,$6(a0)
        movem.l   (a7)+,a0
        bsr.w     existing_com_50_select_record_display_slot_a098_a098
        andi.b    #$f7,$ffc3ec.l
        rts
