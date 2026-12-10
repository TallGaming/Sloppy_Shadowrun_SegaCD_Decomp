; Combine paired fields in a record resource.
; COM_23.P [0x3A98,0x3AD6); 62 bytes in 8 game images.
; Read the resource pointer at record offset +$0E, combine the two
; 48-byte fields, and call the existing resource helpers. The matched
; resource-delta routine uses the same record resource layout.
; Resource and helper bounds remain unproven.

        org     $00ff3a98

update_resource_fields         equ     $00ff3b22
finish_resource_update         equ     $00ff3bb0

combine_record_resource_fields:
        ; Locate the paired resource fields.
        movea.l   $e(a0),a2
        movea.l   a2,a3
        adda.l    #$2,a2
        adda.l    #$32,a3
        move.w    #$2f,d0
combine_record_resource_fields_combine_field_byte:
        ; Combine one pair of field bytes.
        move.b    (a3,d0.w),d1
        add.b     d1,(a2,d0.w)
        dbra      d0,combine_record_resource_fields_combine_field_byte
        adda.l    #$30,a3
        bsr.w     update_resource_fields
        movea.l   $e(a0),a2
        adda.l    #$62,a2
        move.w    $8(a0),d0
        bra.w     finish_resource_update

combine_record_resource_fields_end:
        ifne    combine_record_resource_fields_end-combine_record_resource_fields-$3e
        fail    "combine_record_resource_fields size changed"
        endif
