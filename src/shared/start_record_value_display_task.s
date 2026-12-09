; Start the record value display task.
; COM_10.P [0x627A,0x6294); 26 bytes in 30 overlays.
; Pass the callback at entry+$1A to the task helper. On success, save
; the original A0 at task +$30 and set original A0+$2C to $FF.
; The helper and callback remain separate; their effects are not established.

        org     $00ff627a

record_value_callback   equ     $00ff6294

start_record_value_display_task:
        lea     record_value_callback.l,a1
        bsr.w   start_record_value_display_task-$2692
        bcc.b   .started
        rts
.started:
        move.l  a0,$30(a1)
        move.b  #$ff,$2c(a0)
        rts

start_record_value_display_task_end:
        ifne    start_record_value_display_task_end-start_record_value_display_task-$1a
        fail    "record value display task size changed"
        endif
