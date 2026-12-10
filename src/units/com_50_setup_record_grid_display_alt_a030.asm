; Create an alternate record-linked display. This COM_50 variant positions the
; display from the selected record and calls the maintained grid-coordinate
; and display-slot helpers. The preserved allocator and callbacks remain
; separate.
;
; COM_50.P file+$a030; 104 code bytes.
; Each mapped entry and internal branch target has a named label.
; External helper bodies and data remain separate.

        org     $00ffa030

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
existing_helper_3c38           equ     $00ff3c38
existing_com_50_select_record_display_slot_a098_a098 equ     $00ffa098
existing_position_display_from_selected_record_a0bc equ     $00ffa0bc
existing_copy_record_grid_coordinates_a376 equ     $00ffa376
existing_helper_a388           equ     $00ffa388


; Entry.
setup_record_grid_display_alt_com50:
        lea.l     $ffa0d8.l,a1
        bsr.w     existing_helper_3c38
        bcc.b     setup_record_grid_display_alt_com50_initialize_allocated_record
        rts

; Initialize allocated record.
setup_record_grid_display_alt_com50_initialize_allocated_record:
        move.l    a0,$30(a1)
        move.b    #$ff,task_motion_flag(a0)
        bsr.w     existing_position_display_from_selected_record_a0bc
        clr.w     $20(a1)
        move.w    #$10,$8(a1)
        move.l    #$ffa406,$34(a1)

; Configure grid display.
setup_record_grid_display_alt_com50_configure_grid_display:
        move.w    #$100,$22(a1)
        move.l    #$fffa0000,$16(a1)
        move.w    #$2000,$1c(a1)
        bsr.w     existing_copy_record_grid_coordinates_a376
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     existing_helper_a388
        move.b    #$a5,$6(a0)
        movem.l   (a7)+,a0
        bsr.w     existing_com_50_select_record_display_slot_a098_a098
        andi.b    #$f7,$ffc3ec.l
        rts
