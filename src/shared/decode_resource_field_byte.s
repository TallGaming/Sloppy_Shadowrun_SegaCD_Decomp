; Decode one byte from the selected-record resource.
; COM_10.P [0x342E,0x343C); 14 bytes in 43 game images.
; Read the byte at A2 and advance A2. If bit one is set, add four
; to the byte. The matched resource-field packer calls this helper.

        org     $00ff342e

decode_resource_field_byte:
        ; Decode the next resource-field byte.
        move.b    (a2)+,d1
        btst      #$1,d1
        beq.w     decode_resource_field_byte_done
        addq.b    #$4,d1
decode_resource_field_byte_done:
        rts

decode_resource_field_byte_end:
        ifne    decode_resource_field_byte_end-decode_resource_field_byte-$e
        fail    "decode_resource_field_byte size changed"
        endif
