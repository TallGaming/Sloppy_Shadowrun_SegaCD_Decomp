; Pack three resource-field bytes into two output bytes.
; COM_10.P [0x33FE,0x342E); 48 bytes in 43 game images.
; A2 supplies bytes through the existing helper at +$30; A3 receives the
; packed fields. The matched resource-field task calls this routine.
; Input and output bounds and helper effects remain unproven.

        org     $00ff33fe

pack_resource_field_triplets:
        move.w  #$0f,d0
.group:
        bsr.w   pack_resource_field_triplets+$30
        lsr.b   #3,d1
        andi.b  #$0e,d1
        move.b  d1,(a3)+
        bsr.w   pack_resource_field_triplets+$30
        move.b  d1,d2
        lsr.b   #3,d2
        andi.b  #$0e,d2
        bsr.w   pack_resource_field_triplets+$30
        lsl.b   #1,d1
        andi.b  #$e0,d1
        or.b    d2,d1
        move.b  d1,(a3)+
        dbra    d0,.group
        rts

pack_resource_field_triplets_end:
        ifne    pack_resource_field_triplets_end-pack_resource_field_triplets-$30
        fail    "resource field packer size changed"
        endif
