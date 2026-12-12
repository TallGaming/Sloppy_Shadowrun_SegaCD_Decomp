; SRUN_M.PRG +$371E | 1 mapped registration(s).
; Bits 0 and 1 select a field. Bits 2 and 3 change its value.
; Bit 6 accepts the selection. Preserve the 12 eight-byte table entries.

        org     $00ff371e

selection_table          equ     $00ff39de
refresh_selection        equ     $00ff3b2c
finish_task              equ     $00ff52f2
wait_tick                equ     $00ff5334
scene_variant            equ     $00ffbd08
scene_index              equ     $00ffbd22
scene_state              equ     $00ffbfe4
request_flags            equ     $00ffc352
request_count            equ     $00ffc354
request_source           equ     $00ffc356
request_destination      equ     $00ffc358
input_edges              equ     $00ffc3f9
script_wait              equ     $00ffc414
selection_result         equ     $00ffce68
result_ready             equ     $00ffce6a

select_scene_parameters:
        move.b  input_edges.l,d0
        btst.l  #$0,d0
        bne.w   previous_field
        btst.l  #$1,d0
        bne.w   next_field
        btst.l  #$2,d0
        bne.w   decrement_value
        btst.l  #$3,d0
        bne.w   increment_value
        btst.l  #$6,d0
        bne.w   accept_selection
        rts

accept_selection:
        cmpi.w  #$1,$26(a0)
        beq.b   load_selection
        cmpi.w  #$2,$26(a0)
        beq.w   signal_third_field
        move.w  $28(a0),scene_index.l
        move.w  #$1,selection_result.l
        bra.w   release_script

load_selection:
        move.w  #$1ac,request_count.l
        move.w  #$0,request_source.l
        move.l  #$4e000,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$1ad,request_count.l
        move.w  #$0,request_source.l
        move.l  #$68000,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  $2a(a0),d0
        lsl.w   #$3,d0
        lea.l   selection_table.l,a1
        move.w  0(a1,d0.w),scene_index.l
        move.w  $2(a1,d0.w),scene_variant.l
        cmpi.w  #$1,scene_index.l
        beq.w   second_scene
        cmpi.w  #$2,scene_index.l
        beq.w   other_scene
        move.w  #$10d,request_count.l
        move.w  #$0,request_source.l
        move.l  #$b7e00,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$10b,request_count.l
        move.w  #$0,request_source.l
        move.l  #$2c800,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$18,request_count.l
        move.w  #$0,request_source.l
        move.l  #$14200,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        bra.w   signal_selection

second_scene:
        move.w  #$10d,request_count.l
        move.w  #$0,request_source.l
        move.l  #$b7e00,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$10b,request_count.l
        move.w  #$0,request_source.l
        move.l  #$2c800,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$167,request_count.l
        move.w  #$0,request_source.l
        move.l  #$14200,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        bra.w   signal_selection

other_scene:
        move.w  #$10d,request_count.l
        move.w  #$0,request_source.l
        move.l  #$b7e00,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$10b,request_count.l
        move.w  #$0,request_source.l
        move.l  #$2c800,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$168,request_count.l
        move.w  #$0,request_source.l
        move.l  #$14200,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$1e7,request_count.l
        move.w  #$0,request_source.l
        move.l  #$a4000,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$1f6,request_count.l
        move.w  #$0,request_source.l
        move.l  #$b0000,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$1f7,request_count.l
        move.w  #$0,request_source.l
        move.l  #$3c800,request_destination.l
        bset.b  #$0,request_flags.l
        bsr.w   wait_tick
        move.w  #$1e,scene_state.l

signal_selection:
        move.w  #$2,selection_result.l
        move.b  #$ff,result_ready.l
        bra.b   release_script

; Reserve the original selection table. Only the code ranges are inserted.
        ds.b    96

signal_third_field:
        move.w  #$3,selection_result.l
        move.b  #$ff,result_ready.l

release_script:
        clr.b   script_wait.l
        bra.w   finish_task

previous_field:
        move.w  $26(a0),d0
        subq.w  #$1,d0
        bpl.b   store_previous
        move.w  #$2,d0

store_previous:
        move.w  d0,$26(a0)
        bra.w   refresh_selection

next_field:
        move.w  $26(a0),d0
        addq.w  #$1,d0
        cmpi.w  #$3,d0
        bcs.b   store_next
        clr.w   d0

store_next:
        move.w  d0,$26(a0)
        bra.w   refresh_selection

decrement_value:
        cmpi.w  #$1,$26(a0)
        beq.b   decrement_second
        cmpi.w  #$2,$26(a0)
        beq.b   decrement_third
        move.w  $28(a0),d0
        subq.w  #$1,d0
        bpl.w   save_first_down
        move.w  #$6,d0

save_first_down:
        move.w  d0,$28(a0)
        bra.w   refresh_selection

decrement_second:
        move.w  $2a(a0),d0
        subq.w  #$1,d0
        bpl.w   save_second_down
        move.w  #$b,d0

save_second_down:
        move.w  d0,$2a(a0)
        bra.w   refresh_selection

decrement_third:
        move.w  $1e(a0),d0
        subq.w  #$1,d0
        bpl.w   save_third_down
        move.w  #$9,d0

save_third_down:
        move.w  d0,$1e(a0)
        bra.w   refresh_selection

increment_value:
        cmpi.w  #$1,$26(a0)
        beq.b   increment_second
        cmpi.w  #$2,$26(a0)
        beq.b   increment_third
        move.w  $28(a0),d0
        addq.w  #$1,d0
        cmpi.w  #$7,d0
        bcs.w   save_first_up
        clr.w   d0

save_first_up:
        move.w  d0,$28(a0)
        bra.w   refresh_selection

increment_second:
        move.w  $2a(a0),d0
        addq.w  #$1,d0
        cmpi.w  #$c,d0
        bcs.w   save_second_up
        clr.w   d0

save_second_up:
        move.w  d0,$2a(a0)
        bra.w   refresh_selection

increment_third:
        move.w  $1e(a0),d0
        addq.w  #$1,d0
        cmpi.w  #$a,d0
        bcs.w   save_third_up
        clr.w   d0

save_third_up:
        move.w  d0,$1e(a0)
        bra.w   refresh_selection
