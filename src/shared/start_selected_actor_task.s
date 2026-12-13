; Register the auxiliary actor task and select its record before suspending the script caller.
; Actor table slot $0F at COM_10.P +$678C

        org     $00ff678c

actor_task              equ     $ff67b0
register_task           equ     $ff3be8
select_record           equ     $ff8eac
script_wait             equ     $ffc414
stop_script             equ     $ffc415

start_selected_actor_task:
        lea     actor_task.l,a1
        bsr.w   register_task
        bcc.b   .select
        rts
.select:
        move.b  #$ff,script_wait.l
        move.b  #$ff,stop_script.l
        bsr.w   select_record
        rts
