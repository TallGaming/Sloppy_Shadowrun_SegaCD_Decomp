; Count qualifying values in the selected-record result list.
; COM_10.P [0x5754,0x5784); 48 bytes in 32 overlays.
; Scan the number of bytes in $21ABFA at $21A800. Count values other than
; 1 that are at least the unsigned byte limit at $21ABF1. Write the count
; to $21ABF2. D0-D2, D4, A2 and condition codes change. The count and list
; bounds are not established; a zero count wraps the DBRA loop.

        org     $00ff5754

result_list             equ     $0021a800
result_count            equ     $0021abfa
result_limit            equ     $0021abf1
qualifying_count        equ     $0021abf2

count_selected_record_values:
        clr.w   d2
        move.w  result_count.l,d4
        subq.w  #1,d4
        lea     result_list.l,a2
        move.b  result_limit.l,d1
.next_value:
        move.b  (a2)+,d0
        cmpi.b  #1,d0
        beq.b   .next_item
        cmp.b   d1,d0
        bcs.b   .next_item
        addq.w  #1,d2
.next_item:
        dbra    d4,.next_value
        move.w  d2,qualifying_count.l
        rts

count_selected_record_values_end:
        ifne    count_selected_record_values_end-count_selected_record_values-$30
        fail    "selected record count size changed"
        endif
