; Map the active turn option through the local byte table after the return.
; COM_10.P +$9F96, COM_11.P +$9F96, COM_12.P +$9F96, COM_13.P +$9F96, COM_14.P +$9F96, COM_20.P +$9F96, COM_21.P +$9F96, COM_22.P +$9F96, COM_30.P +$9F96, COM_31.P +$9F96, COM_32.P +$9F96, COM_33.P +$9F96, COM_34.P +$9F96, COM_35.P +$9F96, COM_40.P +$9F96, COM_41.P +$9F96, COM_50.P +$9FE6, COM_51.P +$9F96, COM_52.P +$9F96, COM_60.P +$9F96, COM_61.P +$9F96, COM_62.P +$9F96, COM_63.P +$9F96, COM_64.P +$9F96, COM_65.P +$9F96, COM_66.P +$9F96, COM_67.P +$9F96, COM_70.P +$9F96, COM_71.P +$9F96, COM_72.P +$9F96, COM_73.P +$9F96

        org     $00ff9f96

turn_option             equ     $0021aae4
option_word             equ     $00ffc3a0
option_low              equ     $00ffc3a1
option_flags            equ     $00ffc353

publish_turn_option:
        move.w  turn_option.l,d0
        clr.w   option_word.l
        move.b  option_table(pc,d0.w),option_low.l
        bset    #4,option_flags.l
        rts
option_table:
