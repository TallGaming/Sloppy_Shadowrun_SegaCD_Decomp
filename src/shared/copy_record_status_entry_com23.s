; Copy a selected record-status entry through the COM_23 status table. This
; matches the reviewed COM_42 status-entry flow with the COM_23 table and
; state addresses. A mapped branch enters after index setup.
;
; COM_23.P file+$742c; 52 code bytes.
; Each mapped entry and internal branch target has a named label.
; External helper bodies and data remain separate.

        org     $00ff742c

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
existing_helper_36da           equ     $00ff36da


; Entry.
copy_record_status_entry_com23:
        lea.l     $ff7460.l,a2
        move.w    #$1b,d0

; Copy selected status entry.
copy_record_status_entry_com23_copy_selected_status_entry:
        move.w    d0,d1
        movea.l   $ffc5c4.l,a3
        lsl.w     #$2,d1
        movea.l   (a3,d1.w),a3
        move.w    $ffc61c.l,d1
        lsl.w     #$3,d1
        move.l    (a2,d1.w),(a3)
        move.w    $4(a2,d1.w),$6(a3)
        move.w    $6(a2,d1.w),$8(a3)
        bra.w     existing_helper_36da
