; Publish the selected category to the current record.
; COM_10.P [0x7324,0x7334); 16 bytes in 32 game images.
; Copy the current selection byte to offset +$77 of the selected record.
; Matched record-category selection routines use these fields.

        org     $00ff7324

selected_record                equ     $0021abd4
selected_category              equ     $0021ab06

publish_selected_record_category:
        ; Store the selected category in the current record.
        movea.l   selected_record.l,a1
        move.b    selected_category.l,$77(a1)
        rts

publish_selected_record_category_end:
        ifne    publish_selected_record_category_end-publish_selected_record_category-$10
        fail    "publish_selected_record_category size changed"
        endif
