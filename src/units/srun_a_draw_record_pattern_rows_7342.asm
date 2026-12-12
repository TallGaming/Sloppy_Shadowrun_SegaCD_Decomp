; SRUN_A.P +$7342 | 1 mapped registration(s).
; Process two sets of record rows. Each loop writes paired pattern runs.
; Yield before releasing the script wait flag.

        org     $00ff7342

finish_task              equ     $00ff320e
wait_tick                equ     $00ff3250
select_resource          equ     $00ff42dc
write_pattern_pair       equ     $00ff73ca
write_table_pair         equ     $00ff7400
pattern_table            equ     $00ff7460
record_rows              equ     $00ffc200
script_wait              equ     $00ffc414

draw_record_pattern_rows:
        move.w  #$26,d0
        bsr.w   select_resource
        bsr.w   wait_tick
        lea.l   record_rows.l,a1
        adda.l  #$38,a1
        move.w  #$3,d6
        move.w  #$c1ac,d5

first_rows:
        clr.w   d0
        move.b  (a1),d0
        bsr.w   write_pattern_pair
        clr.w   d0
        move.b  $1(a1),d0
        bsr.w   write_pattern_pair
        adda.l  #$40,a1
        addi.w  #$100,d5
        dbra    d6,first_rows
        lea.l   record_rows.l,a1
        adda.l  #$38,a1
        move.w  #$3,d6
        move.w  #$c1c0,d5
        lea.l   pattern_table.l,a3

second_rows:
        clr.w   d0
        move.b  (a1),d0
        bsr.w   write_table_pair
        clr.w   d0
        move.b  $1(a1),d0
        bsr.w   write_table_pair
        addi.w  #$100,d5
        adda.l  #$40,a1
        dbra    d6,second_rows
        bsr.w   wait_tick
        clr.b   script_wait.l
        bra.w   finish_task
