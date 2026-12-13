; Store the nearest active scene record index in field $7F.
; COM_53.P +$8D08. 3 copies.

        org     $00ff8d08

task_callback              equ     $00ff8eec
allocate_task              equ     $00ff3608
restore_fields             equ     $00ff4e5c
record_table               equ     $00ff9648
get_record_index           equ     $00ff7242
record_index               equ     $00ffc4b8
finish_record_change       equ     $00ff6362
find_nearest_record        equ     $00ff93b2
record_count               equ     $00ffc530
refresh_animation          equ     $00ff38fc

start_nearest_record_com53_8d08:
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
        clr.b     $7c(a0)
        bsr.w     refresh_animation
        rts
