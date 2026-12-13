; Store the nearest active scene record index in field $7F.
; COM_23.P +$A372. 2 copies.

        org     $00ffa372

task_callback              equ     $00ffa3ba
allocate_task              equ     $00ff3064
restore_fields             equ     $00ff49b4
record_table               equ     $00ffa414
get_record_index           equ     $00ff6de4
record_index               equ     $00ffc3b8
finish_record_change       equ     $00ff5ef0
find_nearest_record        equ     $00ffa41e
record_count               equ     $00ffc430

start_nearest_record_com23_a372:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     restore_fields
        move.w    #$a3c0,$6(a0)
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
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
