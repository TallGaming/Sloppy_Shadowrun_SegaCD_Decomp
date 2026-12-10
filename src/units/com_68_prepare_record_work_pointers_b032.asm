; Shadowrun Sega CD -- COM_68.P Derive two work pointers from the selected record slot.
;
; Canonical [0xB032,0xB066), 52 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x6AD0, +0xA7FE, +0xAABA enter this routine.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ffb032

selected_record                equ     $0021abd4
record_work_base               equ     $00ffc090
slot_work_base                 equ     $00ffc1d0
record_work_pointer            equ     $00ffcfec
slot_work_pointer              equ     $00ffcff0

com_68_prepare_record_work_pointers_b032:
        ; Derive two work pointers from the selected record slot.
        movea.l   selected_record.l,a2
        clr.w     d0
        move.b    $40(a2),d0
        mulu.w    #$50,d0
        addi.l    #record_work_base,d0
        move.l    d0,record_work_pointer.l
        clr.w     d0
        move.b    $40(a2),d0
        mulu.w    #$8,d0
        addi.l    #slot_work_base,d0
        move.l    d0,slot_work_pointer.l
        rts

com_68_prepare_record_work_pointers_b032_end:
        ifne    com_68_prepare_record_work_pointers_b032_end-$00ffb066
        fail    "com_68_prepare_record_work_pointers_b032 size changed"
        endif
