; Update the active count and process the next actor request after a yield.
; COM_11.P [$b620,$b68c)  |  108 bytes  |  entry evidence +$3bb6
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ffb620

active_count                   equ     $0021ac0e
set_record_delay               equ     $00ff3cd2
yield_record                   equ     $00ff3cea
refresh_record                 equ     $00ff3efa
release_actor_cell             equ     $00ff4e54

resume_battle_actor_state_com11:
        ; The scheduler observed both this entry and the request check below.
        move.b   $33(a0),$9(a0)
        bsr.w    refresh_record
        cmpi.b   #$5,$47(a0)
        bcs.b    .clear_request
        subq.w   #$1,active_count.l

.clear_request:
        clr.b    $7c(a0)
        bsr.w    yield_record

        ; Consume the pending byte once. Only request thirteen tests the battle flags.
.read_request:
        move.b   $7c(a0),d0
        clr.b    $7c(a0)
        cmpi.b   #$d,d0
        bne.b    .done
        tst.b    $21ac01.l
        beq.b    .done
        move.b   $21ac41.l,$79(a0)
        tst.b    $79(a0)
        beq.b    .blink_actor

.done:
        rts

        ; Release the grid cell and change the display flags across two yields.
.blink_actor:
        bsr.w    release_actor_cell
        move.w   #$14,d0
        bsr.w    set_record_delay
        eori.b   #$80,$6(a0)
        bsr.w    yield_record
        andi.w   #$7f3f,$6(a0)
        bsr.w    yield_record
        clr.b    $7c(a0)
        rts
