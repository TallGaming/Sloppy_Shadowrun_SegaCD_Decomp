; Publish a record-option byte as a word.
; COM_10.P [0x546A,0x5482); 24 bytes in 31 game images.
; Read the selected-record option buffer at task word +$40 and store
; the zero-extended value at $FFCFF4. The option-list builder supplies
; the buffer. Index and buffer bounds remain unproven.

        org     $00ff546a

record_option_buffer           equ     $00ffcdea
published_option_value         equ     $00ffcff4

publish_record_option_index_value:
        ; Read and publish the selected option value.
        move.w    $40(a0),d0
        lea.l     record_option_buffer.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        move.w    d1,published_option_value.l
        rts

publish_record_option_index_value_end:
        ifne    publish_record_option_index_value_end-publish_record_option_index_value-$18
        fail    "publish_record_option_index_value size changed"
        endif
