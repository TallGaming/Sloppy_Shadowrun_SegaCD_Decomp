; Shadowrun Sega CD -- COM_68.P build the selected-record result list
;
; Canonical [0x59FE,0x5A5A), 92 bytes; main-CPU base $FF0000.
; Mapped direct callers at +0x4C1E, +0x5BC0, +0x5C9A, +0x5D6E enter this routine.
; The layout and game-record or grid data match the maintained build_record_result_list path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff59fe

result_list             equ     $0021a800
record_value_count      equ     $0021abfa
record_value_limit      equ     $0021abf1
record_value_list       equ     $00ffce3a

com_68_build_record_result_list_59fe:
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
        bsr.w   com_68_build_record_result_list_59fe-$2536
        addq.b  #1,d0
        bra.b   .accumulate
.advance_result:
        addq.l  #1,a2
.next_item:
        dbra    d4,.next_value
        bsr.w   com_68_build_record_result_list_59fe+$5c
        rts

com_68_build_record_result_list_59fe_end:
        ifne    com_68_build_record_result_list_59fe_end-com_68_build_record_result_list_59fe-$5c
        fail    "record result list size changed"
        endif
