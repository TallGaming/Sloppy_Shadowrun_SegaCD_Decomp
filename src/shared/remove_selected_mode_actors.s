; Remove active actors of the requested mode after restoring each grid cell.
; COM_10.P +$80FC, COM_11.P +$80FC, COM_12.P +$80FC, COM_13.P +$80FC, COM_14.P +$80FC, COM_20.P +$80FC, COM_21.P +$80FC, COM_22.P +$80FC, COM_30.P +$80FC, COM_31.P +$80FC, COM_32.P +$80FC, COM_33.P +$80FC, COM_34.P +$80FC, COM_35.P +$80FC, COM_40.P +$80FC, COM_41.P +$80FC, COM_50.P +$814C, COM_51.P +$80FC, COM_52.P +$80FC, COM_60.P +$80FC, COM_61.P +$80FC, COM_62.P +$80FC, COM_63.P +$80FC, COM_64.P +$80FC, COM_65.P +$80FC, COM_66.P +$80FC, COM_67.P +$80FC, COM_70.P +$80FC, COM_71.P +$80FC, COM_72.P +$80FC, COM_73.P +$80FC

        org     $00ff80fc

actor_pool              equ     $00ffd000
selected_mode           equ     $00ffcfc0
restore_grid_cell       equ     remove_selected_mode_actors-$32a8
release_actor           equ     remove_selected_mode_actors-$4454

remove_selected_mode_actors:
        lea     actor_pool.l,a0
        move.b  selected_mode.l,d0
        move.w  #31,d6
.scan:
        tst.w   0(a0)
        beq.b   .next
        cmp.b   $47(a0),d0
        bne.b   .next
        movem.l d0,-(a7)
        bsr.w   restore_grid_cell
        bsr.w   release_actor
        movem.l (a7)+,d0
.next:
        adda.l  #$80,a0
        dbra    d6,.scan
        rts
