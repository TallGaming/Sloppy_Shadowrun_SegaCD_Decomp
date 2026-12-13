; Set D7 to 17 for the 18 iterations of the existing record label loop.
; COM_10.P +$7B4E

        org     $00ff7b4e


set_record_label_length_com10:
        move.w    #$11,d7
