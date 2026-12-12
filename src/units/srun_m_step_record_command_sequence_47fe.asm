; SRUN_M.PRG +$47FE | 1 mapped registration(s).
; Run a local command and count down the record delay.
; The high word distinguishes control entries from resource addresses.

        org     $00ff47fe

interpret_command        equ     $00ff495e
apply_control            equ     $00ff4a5c
sequence_table           equ     $00ff4ad4
effect_table             equ     $00ff4c50
wait_tick                equ     $00ff5334
submit_run               equ     $00ff561a
queue_word               equ     $00ff58ea
apply_effect             equ     $00ff5dca
record_index             equ     $00ffc49c
script_data              equ     $00ffce8e
record_mode              equ     $00ffceb0

step_record_command_sequence:
        bsr.w   interpret_command
        bsr.w   wait_tick
        subq.w  #$1,$22(a0)
        beq.b   reset_delay
        tst.b   $2d(a0)
        beq.b   yield_record
        clr.w   d0
        move.b  $2d(a0),d0
        subq.w  #$1,d0
        lsl.w   #$3,d0
        lea.l   effect_table.l,a2
        movea.l 0(a2,d0.w),a1
        move.l  $4(a2,d0.w),d2
        move.w  #$3620,d0
        move.w  #$1b00,d1
        movem.l d2,-(a7)
        bsr.w   submit_run
        movem.l (a7)+,d2
        cmpi.b  #$1,record_mode.l
        beq.b   clear_effect
        movea.l script_data.l,a2
        adda.l  d2,a2
        move.b  #$2,d0
        bsr.w   apply_effect

clear_effect:
        clr.b   $2d(a0)

yield_record:
        bsr.w   wait_tick
        bsr.w   wait_tick
        bra.b   step_record_command_sequence

reset_delay:
        move.w  #$4,$22(a0)

read_entry:
        move.w  $28(a0),d0
        lsl.w   #$2,d0
        lea.l   sequence_table.l,a2
        movea.l 0(a2,d0.w),a1
        move.l  a1,d0
        move.l  d0,d1
        swap    d1
        cmpi.w  #$0,d1
        beq.w   test_restart
        cmpi.w  #$1,d1
        beq.w   immediate_command
        cmpi.w  #$2,d1
        beq.b   set_effect
        cmpi.w  #$3,d1
        beq.b   timed_command
        bra.w   load_resource

timed_command:
        bsr.w   queue_word
        addq.w  #$1,$28(a0)
        bsr.w   wait_tick
        bsr.w   wait_tick
        bra.w   step_record_command_sequence

set_effect:
        move.b  d0,$2d(a0)
        addq.w  #$1,$28(a0)
        bra.b   read_entry

immediate_command:
        bsr.w   queue_word
        addq.w  #$1,$28(a0)
        bra.b   read_entry

test_restart:
        tst.w   d0
        beq.b   restart_sequence
        movem.l a2,-(a7)
        bsr.w   apply_control
        movem.l (a7)+,a2

restart_sequence:
        clr.w   $28(a0)
        movea.l (a2),a1

load_resource:
        move.l  a1,$3c(a0)
        eori.b  #$1,$2c(a0)
        bne.b   second_buffer
        move.w  #$20,d0
        move.w  #$d80,d1
        bsr.w   submit_run
        bsr.w   wait_tick
        movea.l $3c(a0),a1
        adda.l  #$1b00,a1
        move.w  #$1b20,d0
        move.w  #$d80,d1
        bsr.w   submit_run
        bsr.w   wait_tick
        clr.w   record_index.l
        addq.w  #$1,$28(a0)
        bra.w   step_record_command_sequence

second_buffer:
        move.w  #$7b00,d0
        move.w  #$d80,d1
        bsr.w   submit_run
        bsr.w   wait_tick
        movea.l $3c(a0),a1
        adda.l  #$1b00,a1
        move.w  #$9600,d0
        move.w  #$d80,d1
        bsr.w   submit_run
        bsr.w   wait_tick
        move.w  #$fec0,record_index.l
        addq.w  #$1,$28(a0)
        bra.w   step_record_command_sequence
