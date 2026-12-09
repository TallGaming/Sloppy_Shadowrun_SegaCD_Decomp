; Select the list position for record byte +$7E.
; COM_42.P [0x68E0,0x691C); 60 bytes in 6 overlays.
; Read the selected record at $FFC4B4 and search the $FF-terminated
; byte list at $FFC42E for record byte +$7E. Store the zero-based match
; position at $FFC71A. If absent, store the list count at $FFC710 minus
; one. The selected record display path calls this routine. Bounds are
; unproven.

        org     $00ff68e0

selected_record                equ     $00ffc4b4
record_list                    equ     $00ffc42e
record_list_count              equ     $00ffc710
selected_list_position         equ     $00ffc71a

select_record_list_position_b:
        ; Read the selected record and initialize the list scan.
        movea.l   selected_record.l,a2
        clr.w     d0
        move.b    $7e(a2),d0
        lea.l     record_list.l,a2
        clr.w     d1
select_record_list_position_b_next_list_byte:
        ; Find the record value or the list terminator.
        move.b    (a2)+,d2
        cmpi.b    #$ff,d2
        beq.b     select_record_list_position_b_use_last_position
        cmp.b     d2,d0
        beq.b     select_record_list_position_b_store_position
        addq.w    #$1,d1
        bra.b     select_record_list_position_b_next_list_byte
select_record_list_position_b_store_position:
        move.w    d1,selected_list_position.l
        rts
select_record_list_position_b_use_last_position:
        ; Fall back to the last list position.
        move.w    record_list_count.l,d1
        subq.w    #$1,d1
        move.w    d1,selected_list_position.l
        rts

select_record_list_position_b_end:
        ifne    select_record_list_position_b_end-select_record_list_position_b-$3c
        fail    "select_record_list_position_b size changed"
        endif
