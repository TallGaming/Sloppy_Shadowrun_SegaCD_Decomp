; SRUN_A.P +$74D8 | 1 mapped registration(s).
; Subtract the byte at record offset +$39 from ten for the repeat count.
; Advance the tile position each time the seven-step counter wraps.

        org     $00ff74d8

finish_task              equ     $00ff320e
wait_tick                equ     $00ff3250
write_tile_pair          equ     $00ff7542
row_index                equ     $00ffc042
script_wait              equ     $00ffc414
meter_state              equ     $00ffced4

step_record_tile_meter:
        movea.l $3c(a0),a1
        move.w  #$a,d0
        sub.b   $39(a1),d0
        move.w  d0,$26(a0)
        clr.w   $28(a0)
        move.w  #$c2ac,d5
        move.w  row_index.l,d0
        mulu.w  #$6,d0
        lsl.w   #$7,d0
        add.w   d0,d5
        clr.w   d0
        move.b  $39(a1),d0
        lsl.w   #$1,d0
        add.w   d0,d4
        move.w  d5,$2a(a0)

draw_step:
        bsr.w   write_tile_pair
        bsr.w   wait_tick
        move.w  $28(a0),d0
        addq.w  #$1,d0
        cmpi.w  #$7,d0
        bcs.b   draw_step
        addq.w  #$2,$2a(a0)
        clr.w   $28(a0)
        subq.w  #$1,$26(a0)
        bne.b   draw_step
        bsr.w   wait_tick
        clr.w   meter_state.l
        clr.b   script_wait.l
        bra.w   finish_task
