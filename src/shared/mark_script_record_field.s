; Script record commands select a byte field in A1 and mark its bit in the word at A2.
; SRUN_M.PRG +$252A, SRUN_A.P +$21BC, COM_10.P +$1E28, COM_11.P +$1E28, COM_12.P +$1E28, COM_13.P +$1E28, COM_14.P +$1E28, COM_20.P +$1E28, COM_21.P +$1E28, COM_22.P +$1E28, COM_23.P +$22DC, COM_24.P +$22DC, COM_30.P +$1E28, COM_31.P +$1E28, COM_32.P +$1E28, COM_33.P +$1E28, COM_34.P +$1E28, COM_35.P +$1E28, COM_40.P +$1E28, COM_41.P +$1E28, COM_50.P +$1E28, COM_51.P +$1E28, COM_52.P +$1E28, COM_60.P +$1E28, COM_61.P +$1E28, COM_62.P +$1E28, COM_63.P +$1E28, COM_64.P +$1E28, COM_65.P +$1E28, COM_66.P +$1E28, COM_67.P +$1E28, COM_68.P +$1E7E, COM_70.P +$1E28, COM_71.P +$1E28, COM_72.P +$1E28, COM_73.P +$1E28

        org     $00ff252a

; D0 contains the index in its high byte. A low byte of $FF
; leaves the field unchanged but still marks it in the companion mask.
mark_script_record_field:
        move.w  d0,d1
        andi.w  #$ff,d1
        lsr.w   #8,d0
        cmpi.w  #$ff,d1
        beq.b   .mark
        move.b  d1,(a1,d0.w)
.mark:
        move.w  (a2),d1
        bset    d0,d1
        move.w  d1,(a2)
        rts
