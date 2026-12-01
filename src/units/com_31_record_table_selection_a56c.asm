; Shadowrun Sega CD -- COM_31.P record/table selection at +0xA56C
;
; Canonical [0xA56C,0xA5A4), 56 bytes / 13 M68000 instructions.
; Main-CPU overlay base $FF0000. Sole BSR +0xA524 is in the continuation
; +0xA516 installed by maintained +0xA4DE, table entry 7 at +0xA4D0.
; The table is called through A3 at +0x8A78 after indexing at +0x8A74.
;
; Set record +$41 to 6. Replace D1's low byte with record +$32, multiply
; D1.w by 6, add record +$33 to the product's low byte, and copy that byte
; to record +$31/+$09. CLR.B/MOVE.B leave D1's upper bytes intact: retain
; that behavior rather than assuming a zero-extended index.
; Save record +$34 at $21AC12, install the preserved local pointer $FFA5A4,
; set word +$22 to $0100, then call preserved +0x3EFA. The caller later
; restores +$34 from $21AC12 on its carry-set path.
;
; The maintained continuation and local record/pointer path support inferred
; game-specific ownership. Field/table/helper/event meanings and runtime
; remain unknown. All helper bodies and data at +0xA5A4 are preserved.

        org     $00ffa56c

saved_record_pointer    equ     $0021ac12
existing_local_pointer equ     $00ffa5a4
existing_helper_3efa   equ     $00ff3efa

com_31_record_table_selection_a56c:
        move.w  #6,d0
        move.b  d0,$41(a0)
        clr.b   d1
        move.b  $32(a0),d1
        mulu.w  d1,d0
        add.b   $33(a0),d0
        move.b  d0,$31(a0)
        move.b  d0,$09(a0)
        move.l  $34(a0),saved_record_pointer.l
        move.l  #existing_local_pointer,$34(a0)
        move.w  #$0100,$22(a0)
        bsr.w   existing_helper_3efa
        rts

com_31_record_table_selection_a56c_end:
        ifne    com_31_record_table_selection_a56c_end-$00ffa5a4
        fail    "COM_31 record table selection size/layout changed"
        endif
