; COM_11 scheduler callback for a grid actor. Carry selects the blocked path.
; COM_11.P +$8AD2

        org     $00ff8ad2

choose_step             equ     $00ff8b2e
find_slot               equ     $00ff8b10
slot_flags              equ     $0021adaa
continue_step           equ     $00ff8cea
update_record           equ     $00ff4fca
update_facing           equ     $00ff4ff4
refresh_record          equ     $00ff3efa

step_grid_actor_com11:
        bsr.w   choose_step
        bcs.b   .blocked
        bsr.w   find_slot
        lea     slot_flags.l,a1
        move.b  #1,(a1,d5.w)
        bra.w   continue_step
.blocked:
        bsr.w   find_slot
        move.b  $ffc01e.l,$41(a0)
        bsr.w   update_record
        bsr.w   update_facing
        bsr.w   refresh_record
        lea     slot_flags.l,a1
        clr.b   (a1,d5.w)
        rts
