; The actor command clears bit 6 only on active records matching the selected mode.
; COM_10.P +$80CE, COM_11.P +$80CE, COM_12.P +$80CE, COM_13.P +$80CE, COM_14.P +$80CE, COM_20.P +$80CE, COM_21.P +$80CE, COM_22.P +$80CE, COM_30.P +$80CE, COM_31.P +$80CE, COM_32.P +$80CE, COM_33.P +$80CE, COM_34.P +$80CE, COM_35.P +$80CE, COM_40.P +$80CE, COM_41.P +$80CE, COM_50.P +$811E, COM_51.P +$80CE, COM_52.P +$80CE, COM_60.P +$80CE, COM_61.P +$80CE, COM_62.P +$80CE, COM_63.P +$80CE, COM_64.P +$80CE, COM_65.P +$80CE, COM_66.P +$80CE, COM_67.P +$80CE, COM_70.P +$80CE, COM_71.P +$80CE, COM_72.P +$80CE, COM_73.P +$80CE

        org     $00ff80ce

actor_pool              equ     $00ffd000
selected_mode           equ     $00ffcfc0

clear_actor_mode_flag:
        lea     actor_pool.l,a1
        move.b  selected_mode.l,d0
        move.w  #31,d6
.scan:
        tst.w   0(a1)
        beq.b   .next
        cmp.b   $47(a1),d0
        bne.b   .next
        bclr    #6,7(a1)
.next:
        adda.l  #$80,a1
        dbra    d6,.scan
        rts
