; Process the script-selected record registered by SRUN_A +$60D4.
; The state and wait helpers remain separate; finish after the CD flag clears.

        org     $00ff6104

state_position_x        equ $00ffceb4
state_position_y        equ $00ffceb6
state_attributes        equ $00ffceb8
record_active           equ $00ffc414
cd_status               equ $00a1200f
publish_state           equ $00ff4d22
set_record_delay        equ $00ff3238
wait_record_task        equ $00ff3250
finish_record_task      equ $00ff320e

srun_a_process_script_record_6104:
        move.w  #$2e,d0
        bsr.w   publish_state
        move.w  #$c230,state_position_x.l
        move.w  #$808,state_position_y.l
        move.w  #$a000,state_attributes.l
        move.w  #$32,d0
        bsr.w   set_record_delay
        bsr.w   wait_record_task
        bsr.w   wait_record_task
        move.w  #$30,d0
        bsr.w   publish_state
        bsr.w   wait_record_task
        btst    #0,cd_status.l
        beq.b   .finish
        rts
.finish:
        clr.b   record_active.l
        bra.w   finish_record_task
