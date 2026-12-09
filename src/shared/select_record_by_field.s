; Select one of 32 records by its type and value byte.
; COM_10.P [0x8EAC,0x8EDC); 48 bytes in 31 overlays.
; Scan $80-byte records from $FFD000. Select the first record with byte
; +$47 equal to 3 and byte +$44 equal to D0.B. If none matches, select
; the second record at $FFD080. Publish A2 at $21ABD4. D6, A2 and
; condition codes change; no bounds outside the fixed scan are implied.

        org     $00ff8eac

record_array            equ     $00ffd000
default_record          equ     $00ffd080
selected_record         equ     $0021abd4

select_record_by_field:
        lea     record_array.l,a2
        move.w  #$001f,d6
.next_record:
        cmpi.b  #3,$47(a2)
        bne.b   .advance
        cmp.b   $44(a2),d0
        beq.b   .selected
.advance:
        adda.l  #$80,a2
        dbra    d6,.next_record
        lea     default_record.l,a2
.selected:
        move.l  a2,selected_record.l
        rts

select_record_by_field_end:
        ifne    select_record_by_field_end-select_record_by_field-$30
        fail    "record selection size changed"
        endif
