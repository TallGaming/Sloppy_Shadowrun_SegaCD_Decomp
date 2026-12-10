; Create a record-linked grid display. A selected record supplies position and
; grid coordinates, and matched helpers copy grid fields and select a display
; slot. The internal mapped entry continues common record configuration. The
; allocator and callback bodies remain separate.
;
; COM_10.P file+$a266; 114 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ffa266

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_3be8           equ     $00ff3be8
existing_helper_8f96           equ     $00ff8f96
existing_select_mode_display_slot_a048 equ     $00ffa048
existing_copy_record_grid_coordinates_a326 equ     $00ffa326
existing_helper_a338           equ     $00ffa338


; Entry.
setup_record_grid_display:
        lea.l     $ffa24a.l,a1
        bsr.w     existing_helper_3be8
        bcc.b     setup_record_grid_display_initialize_allocated_record
        rts

; Initialize allocated record.
setup_record_grid_display_initialize_allocated_record:
        move.l    a0,$30(a1)
        move.b    #$ff,task_motion_flag(a0)
        movea.l   $21abde.l,a2
        move.w    $a(a2),$a(a1)
        move.w    $e(a2),$e(a1)
        move.w    $42(a2),$42(a1)
        move.w    #$83,$8(a1)
        move.l    #$ffa43a,$34(a1)
        move.w    #$33,d0
        bsr.w     existing_helper_8f96

; Configure grid display.
setup_record_grid_display_configure_grid_display:
        move.w    #$100,$22(a1)
        bsr.w     existing_copy_record_grid_coordinates_a326
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     existing_helper_a338
        move.b    #$a0,$6(a0)
        movem.l   (a7)+,a0
        bsr.w     existing_select_mode_display_slot_a048
        andi.b    #$f7,$ffc3ec.l
        rts
