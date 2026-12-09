; Shadowrun Sega CD -- build and count a selected-record result list
;
; COM_10.P [0x56F8,0x5754); 92 bytes in 30 COM overlays.
; Clear 32 bytes at $21A800. For the word count at $21ABFA, read bytes
; from $FFCE3A and accumulate each nonzero increment in the result list.
; The limit byte at $21ABF1 and the external helper at entry-$2462 select
; whether a value of 6 is expanded. Call entry+$5C to count the results.
; The list and count are derived from the selected-record display path.
; Caller bounds for the count and record-derived indexes are not proven;
; a zero word count also wraps the DBRA loop. No registers are explicitly
; saved, and the complete effects of the two external helpers are unknown.
; This routine has no direct VDP access.

        org     $00ff56f8

result_list             equ     $0021a800
record_value_count      equ     $0021abfa
record_value_limit      equ     $0021abf1
record_value_list       equ     $00ffce3a

build_record_result_list:
        lea     result_list.l,a2
        move.w  #$000f,d0
.clear_word:
        clr.w   (a2)+
        dbra    d0,.clear_word
        lea     result_list.l,a2
        lea     record_value_list.l,a3
        move.w  record_value_count.l,d4
        subq.w  #1,d4
.next_value:
        move.b  (a3)+,d0
        addq.b  #1,d0
        cmpi.b  #1,d0
        bne.b   .accumulate
        clr.b   (a2)+
        bra.b   .next_item
.accumulate:
        add.b   d0,(a2)
        move.b  (a2),d1
        cmp.b   record_value_limit.l,d1
        bcc.b   .advance_result
        cmpi.b  #6,d0
        bne.b   .advance_result
        move.w  #6,d0
        bsr.w   build_record_result_list-$2462
        addq.b  #1,d0
        bra.b   .accumulate
.advance_result:
        addq.l  #1,a2
.next_item:
        dbra    d4,.next_value
        bsr.w   build_record_result_list+$5c
        rts

build_record_result_list_end:
        ifne    build_record_result_list_end-build_record_result_list-$5c
        fail    "record result list size changed"
        endif
