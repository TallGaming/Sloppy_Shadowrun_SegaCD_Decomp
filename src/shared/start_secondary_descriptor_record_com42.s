; Create a secondary record and apply the existing scene history.
; COM_42.P +$82F6. Indexed pointer at +$8D68.

        org     $00ff82f6

task_callback              equ     $00ff8346
allocate_task              equ     $00ff3608
initialize_fields          equ     $00ff4dfe
record_table               equ     $00ff86b0
get_record_index           equ     $00ff7242
record_index               equ     $00ffc4b8
finish_record_change       equ     $00ff6362
record_count               equ     $00ffc532
apply_history              equ     $00ff834c
update_animation           equ     $00ff38fc

start_secondary_descriptor_record_com42:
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
