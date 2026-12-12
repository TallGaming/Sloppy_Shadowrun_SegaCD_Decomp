; The script transition resets the two adjacent state bytes in each of four records.
; SRUN_M.PRG +$29D2, SRUN_A.P +$2664, COM_10.P +$22D0, COM_11.P +$22D0, COM_12.P +$22D0, COM_13.P +$22D0, COM_14.P +$22D0, COM_20.P +$22D0, COM_21.P +$22D0, COM_22.P +$22D0, COM_30.P +$22D0, COM_31.P +$22D0, COM_32.P +$22D0, COM_33.P +$22D0, COM_34.P +$22D0, COM_35.P +$22D0, COM_40.P +$22D0, COM_41.P +$22D0, COM_50.P +$22D0, COM_51.P +$22D0, COM_52.P +$22D0, COM_60.P +$22D0, COM_61.P +$22D0, COM_62.P +$22D0, COM_63.P +$22D0, COM_64.P +$22D0, COM_65.P +$22D0, COM_66.P +$22D0, COM_67.P +$22D0, COM_70.P +$22D0, COM_71.P +$22D0, COM_72.P +$22D0, COM_73.P +$22D0

        org     $00ff29d2

first_state_pair        equ     $00ffc238

reset_script_transition_records:
        lea     first_state_pair.l,a1
        move.w  #3,d0
.next:
        move.b  #10,(a1)
        move.b  #10,1(a1)
        adda.l  #$40,a1
        dbra    d0,.next
        rts
