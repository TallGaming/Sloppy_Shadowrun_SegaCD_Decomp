; Store the nearest compatible scene record index in field $7F.
; COM_42.P +$8DAE. 3 copies.

        org     $00ff8dae

task_callback              equ     $00ff8e50
allocate_task              equ     $00ff3608
restore_fields             equ     $00ff4e5c
record_table               equ     $00ff94ba
get_record_index           equ     $00ff7242
record_index               equ     $00ffc4b8
finish_record_change       equ     $00ff6362
find_nearest_record        equ     $00ff9228
record_count               equ     $00ffc530

start_nearest_record_com42_8dae:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     restore_fields
        move.w    #$a3c0,$6(a0)
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
        move.b    #$a,$73(a0)
        move.b    #$a,$74(a0)
        movea.l   a0,a1
        bsr.w     get_record_index
        move.w    d0,record_index.l
        bsr.w     finish_record_change
        ; Convert the selected neighbour to its scene index.
        bsr.w     find_nearest_record
        bsr.w     get_record_index
        move.b    d0,$7f(a0)
        addq.w    #$1,record_count.l
        rts
