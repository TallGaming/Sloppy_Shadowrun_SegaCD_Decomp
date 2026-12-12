; Three script handlers select A3. The command argument supplies word 0 of a 16-word block.
; SRUN_M.PRG +$2478, SRUN_A.P +$210A, COM_10.P +$1D76, COM_11.P +$1D76, COM_12.P +$1D76, COM_13.P +$1D76, COM_14.P +$1D76, COM_20.P +$1D76, COM_21.P +$1D76, COM_22.P +$1D76, COM_30.P +$1D76, COM_31.P +$1D76, COM_32.P +$1D76, COM_33.P +$1D76, COM_34.P +$1D76, COM_35.P +$1D76, COM_40.P +$1D76, COM_41.P +$1D76, COM_50.P +$1D76, COM_51.P +$1D76, COM_52.P +$1D76, COM_60.P +$1D76, COM_61.P +$1D76, COM_62.P +$1D76, COM_63.P +$1D76, COM_64.P +$1D76, COM_65.P +$1D76, COM_66.P +$1D76, COM_67.P +$1D76, COM_68.P +$1DCC, COM_70.P +$1D76, COM_71.P +$1D76, COM_72.P +$1D76, COM_73.P +$1D76

        org     $00ff2478

script_cursor           equ     $00ffc40c

read_script_word_block:
        move.w  d0,(a3)+
        movea.l script_cursor.l,a2
        move.w  #14,d6
.next:
        move.w  (a2)+,(a3)+
        dbra    d6,.next
        move.l  a2,script_cursor.l
        rts
