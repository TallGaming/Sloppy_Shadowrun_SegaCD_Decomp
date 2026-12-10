; Copy a selected record-status entry through the table pointer at $FFC6C4.
; The matched status-table preparer calls the primary entry; a separate mapped
; branch enters after the initial index setup. The routine tail-branches to an
; existing helper.
;
; COM_42.P file+$7842; 52 code bytes.
; Mapped entries and internal branch targets have named labels.
; External helpers and data are not included in this source.

        org     $00ff7842

task_callback                  equ     $0002
saved_callback                 equ     $0038
motion_x                       equ     $0012
motion_y                       equ     $0016
task_motion_flag               equ     $002c
task_direction                 equ     $0030
existing_helper_3c7c           equ     $00ff3c7c


; Entry.
copy_record_status_entry_com42:
        lea.l     $ff7876.l,a2
        move.w    #$1b,d0

; Copy selected status entry.
copy_record_status_entry_com42_copy_selected_status_entry:
        move.w    d0,d1
        movea.l   $ffc6c4.l,a3
        lsl.w     #$2,d1
        movea.l   (a3,d1.w),a3
        move.w    $ffc71c.l,d1
        lsl.w     #$3,d1
        move.l    (a2,d1.w),(a3)
        move.w    $4(a2,d1.w),$6(a3)
        move.w    $6(a2,d1.w),$8(a3)
        bra.w     existing_helper_3c7c
