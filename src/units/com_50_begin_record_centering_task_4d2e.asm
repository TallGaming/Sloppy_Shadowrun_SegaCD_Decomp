; Start a record-centering task.
; COM_50.P [0x4D2E,0x4D46), called from the matched record-centering routine.
; Pass the local descriptor to the existing task setup helper.
; On carry clear, set the record-centering state word at $21ABAC.
; The descriptor and helper remain separate; their effects and bounds
; are not established by this routine.

        org     $00ff4d2e

task_descriptor         equ     $00ff4d46
existing_task_setup     equ     $00ff3c38
centering_task_active   equ     $0021abac

com_50_begin_record_centering_task_4d2e:
        lea.l   task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .ready
        rts

.ready:
        move.w  #1,centering_task_active.l
        rts

com_50_begin_record_centering_task_4d2e_end:
        ifne    com_50_begin_record_centering_task_4d2e_end-com_50_begin_record_centering_task_4d2e-$18
        fail    "task setup size changed"
        endif
