; Start the secondary record and restore scene history.
; COM_23.P +$7E9A. Indexed pointer at +$883C.

        org     $00ff7e9a

task_callback              equ     $00ff7eea
allocate_task              equ     $00ff3064
initialize_fields          equ     $00ff4958
record_table               equ     $00ff81e0
get_record_index           equ     $00ff6de4
record_index               equ     $00ffc3b8
finish_record_change       equ     $00ff5ef0
record_count               equ     $00ffc432
apply_history              equ     $00ff7efa
update_animation           equ     $00ff335a

start_secondary_descriptor_record_com23:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     initialize_fields
        move.w    #$a3c0,$6(a0)
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
        move.b    #$a,$73(a0)
        move.b    #$a,$74(a0)
        movea.l   a0,a1
        ; Publish the new index before updating the active count.
        bsr.w     get_record_index
        move.w    d0,record_index.l
        bsr.w     finish_record_change
        addq.w    #$1,record_count.l
        bsr.w     apply_history
        bsr.w     update_animation
        rts
