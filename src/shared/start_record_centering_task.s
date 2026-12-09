; Start the record centering task.
; COM_10.P [0x4CDE,0x4CF6); 24 bytes in 30 overlays.
; The matched centering routine calls this entry. Pass the callback at
; entry+$18 to the task helper and set $21ABAC to 1 on success.
; The callback and helper remain separate; their effects are not established.

        org     $00ff4cde

centering_callback      equ     $00ff4cf6
centering_active        equ     $0021abac

start_record_centering_task:
        lea     centering_callback.l,a1
        bsr.w   start_record_centering_task-$10f6
        bcc.b   .started
        rts
.started:
        move.w  #1,centering_active.l
        rts

start_record_centering_task_end:
        ifne    start_record_centering_task_end-start_record_centering_task-$18
        fail    "record centering task size changed"
        endif
