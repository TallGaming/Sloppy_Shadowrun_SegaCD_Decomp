; Create an alternate record-linked display. A matched helper positions it
; from the selected record, and other matched helpers copy grid fields and
; select a display slot. The mapped internal entry continues configuration;
; preserved allocator and callback bodies remain separate.
;
; COM_10.P file+$9fe0; 104 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ff9fe0

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_3be8           equ     $00ff3be8
existing_select_mode_display_slot_a048 equ     $00ffa048
existing_position_display_from_selected_record_a06c equ     $00ffa06c
existing_copy_record_grid_coordinates_a326 equ     $00ffa326
existing_helper_a338           equ     $00ffa338


; Entry.
setup_record_grid_display_alt:
        lea.l     $ffa088.l,a1
        bsr.w     existing_helper_3be8
        bcc.b     setup_record_grid_display_alt_initialize_allocated_record
        rts

; Initialize allocated record.
setup_record_grid_display_alt_initialize_allocated_record:
        move.l    a0,$30(a1)
        move.b    #$ff,task_motion_flag(a0)
        bsr.w     existing_position_display_from_selected_record_a06c
        clr.w     $20(a1)
        move.w    #$10,$8(a1)
        move.l    #$ffa3b6,$34(a1)

; Configure grid display.
setup_record_grid_display_alt_configure_grid_display:
        move.w    #$100,$22(a1)
        move.l    #$fffa0000,$16(a1)
        move.w    #$2000,$1c(a1)
        bsr.w     existing_copy_record_grid_coordinates_a326
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     existing_helper_a338
        move.b    #$a5,$6(a0)
        movem.l   (a7)+,a0
        bsr.w     existing_select_mode_display_slot_a048
        andi.b    #$f7,$ffc3ec.l
        rts
