; The grid setup copies 58 actor bytes from a 64-byte slot and applies the scene coordinates.
; COM_11.P +$4348

        org     $00ff4348

actor_slots             equ     $00ffc200
position_record         equ     $00ff4eac
update_record           equ     $00ff4fca
update_facing           equ     $00ff4ff4

com_11_load_grid_actor_4348:
        move.b  (a2)+,8(a0)
        clr.w   d0
        move.b  4(a2),d0
        mulu.w  #$40,d0
        andi.l  #$ffff,d0
        lea     actor_slots.l,a3
        adda.l  d0,a3
        move.w  #$39,d0
        movea.l a0,a4
        adda.l  #$40,a4
.copy:
        move.b  (a3)+,(a4)+
        dbra    d0,.copy
        move.b  1(a2),$41(a0)
        move.b  2(a2),$42(a0)
        move.b  3(a2),$43(a0)
        move.b  6(a2),$46(a0)
        bsr.w   position_record
        bsr.w   update_record
        bsr.w   update_facing
        cmpi.b  #2,$44(a0)
        bne.b   .done
        move.b  $75(a0),$ffa732.l
.done:
        rts
