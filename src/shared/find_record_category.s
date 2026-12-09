; Find the first category ID in the seven-byte record value list.
; COM_10.P [0xA65A,0xA684); 42 bytes in 32 copies.
; IDs $0B through $0E return 1 through 4 in D1.w. If none match, return
; zero in D1.w. D6, A2 and condition codes also change. List bounds and
; the precise category meanings are not established.

        org     $00ffa65a

record_category_list    equ     $0021ad8e

find_record_category:
        lea     record_category_list.l,a2
        move.w  #6,d6
.next_id:
        cmpi.b  #$0b,(a2)
        bcs.b   .continue
        cmpi.b  #$0f,(a2)
        bcs.b   .found
.continue:
        addq.l  #1,a2
        dbra    d6,.next_id
        clr.w   d1
        rts
.found:
        clr.w   d1
        move.b  (a2),d1
        subi.w  #$000a,d1
        rts

find_record_category_end:
        ifne    find_record_category_end-find_record_category-$2a
        fail    "record category lookup size changed"
        endif
