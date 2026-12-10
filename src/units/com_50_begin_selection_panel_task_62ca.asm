; Start a selected-record panel task.
; COM_50.P [0x62CA,0x62E4), called from the matched record-selection panel.
; Pass the local descriptor to the existing task setup helper.
; On carry clear, link the new A1 record to A0 and set byte +$2C.
; The descriptor and helper remain separate; their effects and bounds
; are not established by this routine.

        org     $00ff62ca

task_descriptor         equ     $00ff62e4
existing_task_setup     equ     $00ff3c38

com_50_begin_selection_panel_task_62ca:
        lea.l   task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .ready
        rts

.ready:
        move.l  a0,$30(a1)
        move.b  #$ff,$2c(a0)
        rts

com_50_begin_selection_panel_task_62ca_end:
        ifne    com_50_begin_selection_panel_task_62ca_end-com_50_begin_selection_panel_task_62ca-$1a
        fail    "task setup size changed"
        endif
