; Shadowrun Sega CD -- COM_70.P record-selection panel at +0x5B0E
;
; Canonical [0x5B0E,0x5B60), 82 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x483E, +0x4AB4 enter this routine. Its layout
; and selection state match the maintained COM_30 panel path.
; Internal entry +$3A has a mapped branch at entry-$36. At that entry,
; A0 supplies the existing task record. Helper bounds and runtime are unproven.

        org     $00ff5b0e

first_record_pointer           equ     $0021abda
selected_record_pointer        equ     $0021abde
selected_record_mode           equ     $0021ac17
publish_selection_mode         equ     $00ff2f94
prepare_record_panel_values    equ     $00ffae64
wait_record_task               equ     $00ff3cea
prepare_record_panel           equ     $00ff6120
finish_record_panel            equ     $00ff627a
resume_record_task             equ     $00ff5b8a

com_70_record_selection_panel_5b0e:
        ; Save the continuation and prepare the selection panel.
        movem.l   (a7)+,d0
        move.l    d0,$38(a0)
        move.w    #$29,d0
        bsr.w     publish_selection_mode
        move.w    #$2a,d0
        bsr.w     publish_selection_mode
        bsr.w     prepare_record_panel_values
        bsr.w     wait_record_task
        bsr.w     prepare_record_panel
        bsr.w     wait_record_task
        move.b    #$1,selected_record_mode.l
        move.l    first_record_pointer.l,selected_record_pointer.l
com_70_record_selection_panel_5b0e_resume_panel_entry:
        ; Internal entry: A0 supplies the existing task record.
        bsr.w     finish_record_panel
        bsr.w     wait_record_task
        tst.b     $2c(a0)
        beq.b     com_70_record_selection_panel_5b0e_resume_task
        rts
com_70_record_selection_panel_5b0e_resume_task:
        ; Resume the existing record task.
        bsr.w     wait_record_task
        bra.w     resume_record_task

com_70_record_selection_panel_5b0e_end:
        ifne    com_70_record_selection_panel_5b0e_end-$00ff5b60
        fail    "com_70_record_selection_panel_5b0e size changed"
        endif
