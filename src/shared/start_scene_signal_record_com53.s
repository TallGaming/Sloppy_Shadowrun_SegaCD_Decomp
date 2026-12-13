; Start the scene signal callback and set the record flags.
; COM_53.P +$8D6E. Indexed pointer at +$8CA0.

        org     $00ff8d6e

task_callback              equ     $00ff8da0
allocate_task              equ     $00ff3608
initialize_signal          equ     $00ff4e5c

start_scene_signal_record_com53:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     initialize_signal
        move.w    #$2380,$6(a0)
        rts
