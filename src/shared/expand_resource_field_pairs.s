; Expand each two-byte resource field into three output bytes.
; COM_10.P [0x33D6,0x33FE); 40 bytes in 43 game images.
; A2 supplies 16 pairs and A3 receives 16 triplets. The matched record-slot
; resource setup calls this routine. Input and output bounds are unproven.

        org     $00ff33d6

expand_resource_field_pairs:
        move.w  #$0f,d0
.group:
        move.b  (a2)+,d1
        lsl.b   #3,d1
        andi.b  #$70,d1
        move.b  d1,(a3)+
        move.b  (a2),d1
        lsl.b   #3,d1
        andi.b  #$70,d1
        move.b  d1,(a3)+
        move.b  (a2)+,d1
        lsr.b   #1,d1
        andi.b  #$70,d1
        move.b  d1,(a3)+
        dbra    d0,.group
        rts

expand_resource_field_pairs_end:
        ifne    expand_resource_field_pairs_end-expand_resource_field_pairs-$28
        fail    "resource field expander size changed"
        endif
