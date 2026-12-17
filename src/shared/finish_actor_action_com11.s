; Apply the action cost to the selected actor and resume the combat loop.
; COM_11.P [$40e4,$411e)  |  58 bytes  |  entry evidence +$417a
; Slot zero reaches this tail independently of the unresolved action table paths.

        org      $00ff40e4

active_actor                   equ     $0021abd4
yield_record                   equ     $00ff3cea
combat_loop                    equ     $00ff401e
alternate_action               equ     $00ff413e
combat_phase                   equ     $00ffce70
action_mode                    equ     $00ffcfae

finish_actor_action_com11:
        ; Slot zero enters here. The shared tail stops before the next action.
        cmpi.w   #$1,action_mode.l
        bne.b    .deduct_cost
        bra.w    alternate_action

.deduct_cost:
        clr.w    action_mode.l

        ; Read the active actor only after the special action test.
        movea.l  active_actor.l,a1
        move.b   $7b(a1),d0
        subi.b   #$a,d0
        bpl.b    .store_balance
        clr.b    d0

.store_balance:
        move.b   d0,$7b(a1)
        bsr.w    yield_record
        move.w   #$1,combat_phase.l
        bra.w    combat_loop
