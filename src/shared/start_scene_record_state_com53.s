; Create a descriptor record and publish its index before increasing the count.
; COM_53.P +$A252. Indexed pointer at +$8C84.

        org     $00ffa252

task_callback              equ     $00ffa29a
allocate_task              equ     $00ff3608
initialize_fields          equ     $00ff4dfe
record_table               equ     $00ffada0
get_record_index           equ     $00ff7242
record_index               equ     $00ffc4b8
finish_record_change       equ     $00ff6362
record_count               equ     $00ffc532

start_scene_record_state_com53:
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
        rts
