; COM_10.P +$884E. Mode two starts the party phase.
; Save nonzero grid positions. After the wait, arm actors in state three.

        org     $00ff884e

wait_for_party          equ $00ff88cc
lookup_actor            equ $00ff8e84
party_task              equ $00ff9210
phase_task              equ $00ff401e
party_cells             equ $0021ab78
saved_cells             equ $0021ad74
active_count            equ $0021ac10
party_ids               equ $00ffbff6
script_busy             equ $00ffc414
phase_counter           equ $00ffce6e
scene_mode              equ $00ffce74
phase_flags             equ $00ffcff6

start_party_phase:
        move.b  #$ff,script_busy.l
        lea     party_cells.l,a1
        lea     saved_cells.l,a2
        move.w  #4,d6
.save:
        move.w  (a1)+,d0
        beq.b   .next_cell
        move.w  d0,(a2)
.next_cell:
        addq.l  #2,a2
        dbra    d6,.save
        bsr.w   wait_for_party

        ; The wait helper restores this PC from record offset $38.
        clr.w   d5
        lea     party_ids.l,a2
        move.w  #4,d6
.actor:
        move.b  (a2)+,d0
        beq.b   .next_actor
        bsr.w   lookup_actor
        cmpi.b  #3,$47(a1)
        bne.b   .next_actor
        move.l  #party_task,2(a1)
        addq.w  #1,d5
.next_actor:
        dbra    d6,.actor
        move.w  d5,active_count.l
        clr.w   phase_counter.l
        move.l  #phase_task,2(a0)
        clr.w   scene_mode.l
        move.l  #$20000,phase_flags.l
        clr.b   script_busy.l
        rts
