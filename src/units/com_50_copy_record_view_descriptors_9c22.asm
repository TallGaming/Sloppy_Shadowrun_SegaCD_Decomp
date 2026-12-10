; Shadowrun Sega CD -- com 50 copy record view descriptors 9c22.
;
; COM_50.P [0x9C22,0x9C3E), 28 bytes; mapped direct
; callers at +0x9948, +0x9AD6. Matched record, option or grid state supports
; game-code provenance. Data bounds and runtime behavior remain unproven.

        org     $00ff9c22

first_record_view_source      equ     $0021ac24
second_record_view_source     equ     $0021ac28
first_record_view_target      equ     $0021ac2c
second_record_view_target     equ     $0021ac30
queue_display_update          equ     $00ff2f94

com_50_copy_record_view_descriptors_9c22:
        ; Copy the selected record-view pair and queue its display update.
        move.l  first_record_view_source.l,first_record_view_target.l
        move.l  second_record_view_source.l,second_record_view_target.l
        move.w  #$8901,d0
        bra.w   queue_display_update

com_50_copy_record_view_descriptors_9c22_end:
        ifne    com_50_copy_record_view_descriptors_9c22_end-$00ff9c3e
        fail    "com_50_copy_record_view_descriptors_9c22 size changed"
        endif
