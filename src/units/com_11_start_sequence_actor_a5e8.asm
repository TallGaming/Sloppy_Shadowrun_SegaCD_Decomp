; Selector 5 sets the frame counter and points the record to its local sequence.
; COM_11.P +$A5E8

        org     $00ffa5e8

sequence_task           equ     $00ffa608
actor_sequence          equ     $00ffa610
register_task           equ     $00ff3be8
load_actor              equ     $00ff43ac

com_11_start_sequence_actor_a5e8:
        lea     sequence_task.l,a1
        bsr.w   register_task
        movea.l a1,a0
        bsr.w   load_actor
        move.w  #$0100,$22(a0)
        move.l  #actor_sequence,$34(a0)
        rts
