; Register the auxiliary actor task and select its record before suspending the script caller.
; Actor table slot $0F at COM_50.P +$67DC

        org     $00ff67dc

actor_task              equ     $ff6800
register_task           equ     $ff3c38
select_record           equ     $ff8efc
script_wait             equ     $ffc414
stop_script             equ     $ffc415

com_50_start_selected_actor_task_67dc:
        lea     actor_task.l,a1
        bsr.w   register_task
        bcc.b   .select
        rts
.select:
        move.b  #$ff,script_wait.l
        move.b  #$ff,stop_script.l
        bsr.w   select_record
        rts
