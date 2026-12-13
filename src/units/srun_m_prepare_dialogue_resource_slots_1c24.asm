; Use dialogue slots two and three in mode one. Otherwise use only slot three.
; SRUN_M.PRG +$1C24. 1 copy.

        org     $00ff1c24

dialogue_mode              equ     $00ffc448
task_callback              equ     $00ff1c5e
load_slot                  equ     $00ff5dca
record_resources           equ     $00ffce8e

srun_m_prepare_dialogue_resource_slots_1c24:
        cmpi.w    #$1,dialogue_mode.l
        beq.b     record_ready
        lea.l     task_callback.l,a2
        move.b    #$3,d0
        bra.w     load_slot

record_ready:
        lea.l     task_callback.l,a2
        move.b    #$2,d0
        bsr.w     load_slot
        movea.l   record_resources.l,a2
        adda.l    #$20,a2
        move.b    #$3,d0
        bra.w     load_slot
