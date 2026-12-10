; Update the selected record cell from the game coordinate bytes. The routine
; calls matched cell-clear and cell-assign helpers. A mapped internal entry
; installs the existing continuation and sets the task flag.
;
; COM_68.P file+$4634; 70 code bytes.
; Each mapped entry and internal branch target has a named label.
; External helper bodies and data remain separate.

        org     $00ff4634

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
existing_helper_4376           equ     $00ff4376
existing_com_68_record_cell_clear_5166_5166 equ     $00ff5166
existing_com_68_record_cell_assign_517c_517c equ     $00ff517c
existing_helper_51d8           equ     $00ff51d8


; Entry.
update_selected_record_cell_com68:
        movem.l   a0,-(a7)
        movea.l   $21abd4.l,a0
        bsr.w     existing_com_68_record_cell_clear_5166_5166
        move.b    $21abee.l,$41(a0)
        move.b    $21abef.l,$42(a0)
        bsr.w     existing_helper_51d8
        bsr.w     existing_com_68_record_cell_assign_517c_517c
        movem.l   (a7)+,a0
        movea.l   $21abd4.l,a1
        bra.w     existing_helper_4376

; Set record continuation.
update_selected_record_cell_com68_set_record_continuation:
        move.l    #$ff88d8,task_callback(a0)
        move.b    #$ff,$ffc414.l
        rts
