; Process the resource groups selected by the state script.
; Shadowrun script and record logic. Runtime bounds remain unverified.

        org     $00ff352c

prepare_group       equ     $00ff3830
finish_group        equ     $00ff3202
submit_request      equ     $00ff321c
wait_for_request    equ     $00ff322a
prepare_stream      equ     $00ff3866
expand_block        equ     $00ff2faa
transfer_frame      equ     $00ff277e
yield_record        equ     $00ff2498
finish_record       equ     $00ff2456
request_flags       equ     $00200000
request_index       equ     $00200002
request_target      equ     $00200006
current_index       equ     $00ffce78
group_remaining     equ     $00ffce7a
next_index          equ     $00ffce7e
use_next_index      equ     $00ffcfd0
script_pending      equ     $00ffc414
block_buffer        equ     $0021b400

srun_x_process_script_resource_groups_352c:
        ; The state script supplies the group count through +$34FA.
        bsr.w   prepare_group
        tst.b   use_next_index.l
        bne.b   consume_first
        move.w  current_index.l,d0
        move.w  d0,request_index.l
        move.l  #$c2200,request_target.l
        bset.b  #0,request_flags.l
        bsr.w   submit_request
        bsr.w   wait_for_request
consume_first:
        addq.w  #1,current_index.l
        subq.b  #1,group_remaining.l
check_group:
        tst.b   group_remaining.l
        bne.b   current_item
        subq.w  #1,$26(a0)
        beq.b   last_group
        bsr.w   prepare_group
        bra.b   current_item
last_group:
        ; $FFFF ends the chain. Otherwise retain the next script index.
        cmpi.w  #$ffff,next_index.l
        bne.b   chain_group
        bsr.w   finish_group
        clr.b   use_next_index.l
        bra.b   read_stream
chain_group:
        move.b  #$ff,use_next_index.l
        move.w  next_index.l,d0
        bra.b   request_item
current_item:
        move.w  current_index.l,d0
request_item:
        move.w  d0,request_index.l
        move.l  #$c2200,request_target.l
        bset.b  #0,request_flags.l
        bsr.w   submit_request
read_stream:
        bsr.w   prepare_stream
        move.l  #$202200,$34(a0)
next_block:
        ; Preserve the original word test after the two byte loads.
        movea.l $34(a0),a1
        move.b  (a1),d0
        move.b  1(a1),d1
        or.w    d1,d0
        beq.b   stream_done
        lea.l   block_buffer.l,a2
        bsr.w   expand_block
        move.l  a1,$34(a0)
        lea.l   block_buffer.l,a1
        move.w  #$2400,d1
        move.w  #$80,d0
        bsr.w   transfer_frame
        bsr.w   yield_record
        bra.b   next_block
stream_done:
        bsr.w   wait_for_request
        addq.w  #1,current_index.l
        subq.b  #1,group_remaining.l
        tst.w   $26(a0)
        bne.w   check_group
        clr.b   script_pending.l
        bra.w   finish_record
