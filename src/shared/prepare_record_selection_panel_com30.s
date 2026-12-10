; Prepare the record-selection panel for COM_30.
; COM_30.P [0x5B0E,0x5B60); 82 bytes in 2 game images.
; Save the continuation, publish the panel modes, and call existing
; record panel helpers. The internal entry resumes with the task record
; in A0. Mapped callers and record pointers establish the selection path.

        org     $00ff5b0e

first_record_pointer           equ     $0021abda
selected_record_pointer        equ     $0021abde
selected_record_mode           equ     $0021ac17
publish_selection_mode         equ     $00ff2f94
prepare_record_panel_values    equ     $00ffaeb8
wait_record_task               equ     $00ff3cea
prepare_record_panel           equ     $00ff6120
finish_record_panel            equ     $00ff627a
resume_record_task             equ     $00ff5b8a

prepare_record_selection_panel_com30:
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
prepare_record_selection_panel_com30_resume_panel_entry:
        ; Internal entry: A0 supplies the existing task record.
        bsr.w     finish_record_panel
        bsr.w     wait_record_task
        tst.b     $2c(a0)
        beq.b     prepare_record_selection_panel_com30_resume_task
        rts
prepare_record_selection_panel_com30_resume_task:
        ; Resume the existing record task.
        bsr.w     wait_record_task
        bra.w     resume_record_task

prepare_record_selection_panel_com30_end:
        ifne    prepare_record_selection_panel_com30_end-prepare_record_selection_panel_com30-$52
        fail    "prepare_record_selection_panel_com30 size changed"
        endif
