; Translate the dialogue pointer and select the page buffer.
; COM_23.P +$1774

        org     $00ff1774

page_address               equ     $00ffb868
request_flags              equ     $00ffb852

request_dialogue_page_com23:
        move.l    $30(a0),d0
        subi.l    #$210000,d0
        addi.l    #$90000,d0
        move.l    d0,page_address.l
        ; Signal the request after writing its parameters.
        bset.b    #$2,request_flags.l
        move.l    #$204400,$3c(a0)
        rts
