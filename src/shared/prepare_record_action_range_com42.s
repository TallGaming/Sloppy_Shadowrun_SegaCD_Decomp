; Prepare record action fields and grid range for COM_42 through COM_44.
; COM_42.P [0x9A6C,0x9B70); 260 bytes in 3 overlays.
; The action dispatcher calls this before the matched grid-search and
; action-value routines. Record +$52 indexes 26-byte action records.
; The routine publishes fields, derives a count and stores a search radius.
; Record, table and divisor bounds are not established.

        org     $00ff9a6c

acting_record                equ     $00ffc4ba
action_record_table          equ     $00ffc75a
action_kind                  equ     $00ffc548
action_value_a               equ     $00ffc54a
saved_action_value_a         equ     $00ffc554
action_mode                  equ     $00ffc54c
saved_action_mode            equ     $00ffc556
action_value_b               equ     $00ffc54e
action_value_c               equ     $00ffc550
action_scale                 equ     $00ffc552
action_count                 equ     $00ffc4c6
search_radius                equ     $00ffc478
action_threshold_table       equ     $00ff97aa

prepare_record_action_range_com42:
        ; Read selected action fields from the indexed 26-byte record.
        movea.l   acting_record.l,a1
        clr.w     d2
        move.b    $52(a1),d2
        mulu.w    #$1a,d2
        movea.l   action_record_table.l,a2
        clr.w     d0
        move.b    $12(a2,d2.w),d0
        move.w    d0,action_kind.l
        clr.w     d0
        move.b    $13(a2,d2.w),d0
        move.w    d0,action_value_a.l
        move.w    d0,saved_action_value_a.l
        clr.w     d0
        move.b    $14(a2,d2.w),d0
        move.w    d0,action_mode.l
        move.w    d0,saved_action_mode.l
        clr.w     d0
        move.b    $15(a2,d2.w),d0
        move.w    d0,action_value_b.l
        clr.w     d0
        move.b    $16(a2,d2.w),d0
        move.w    d0,action_value_c.l
        clr.w     d0
        move.b    $17(a2,d2.w),d0
        move.w    d0,action_scale.l
        ; Derive the action count from its mode and scale.
        move.w    #$2,action_count.l
        cmpi.w    #$1,action_mode.l
        beq.b     prepare_record_action_range_com42_select_range
        cmpi.w    #$2,action_mode.l
        beq.b     prepare_record_action_range_com42_select_range
        cmpi.w    #$3,action_mode.l
        beq.b     prepare_record_action_range_com42_scaled_count
        move.w    #$1,action_count.l
        bra.b     prepare_record_action_range_com42_select_range
prepare_record_action_range_com42_scaled_count:
        clr.l     d0
        move.w    action_value_a.l,d0
        move.w    action_scale.l,d1
        divu.w    d1,d0
        cmpi.w    #$0,d0
        bne.b     prepare_record_action_range_com42_clamp_count
        addq.w    #$1,d0
        bra.b     prepare_record_action_range_com42_publish_count
prepare_record_action_range_com42_clamp_count:
        cmpi.w    #$8,d0
        bcs.b     prepare_record_action_range_com42_publish_count
        move.w    #$7,d0
prepare_record_action_range_com42_publish_count:
        move.w    d0,action_count.l
prepare_record_action_range_com42_select_range:
        ; Select a grid range; two action kinds scale it by record byte +$42.
        move.w    action_kind.l,d2
        lsl.w     #$3,d2
        lea.l     action_threshold_table.l,a2
        clr.w     d0
        move.b    $6(a2,d2.w),d0
        cmpi.w    #$d,action_kind.l
        beq.b     prepare_record_action_range_com42_scale_range_by_record
        cmpi.w    #$e,action_kind.l
        beq.b     prepare_record_action_range_com42_scale_range_by_record
        move.w    d0,search_radius.l
        rts
prepare_record_action_range_com42_scale_range_by_record:
        clr.w     d2
        move.b    $42(a1),d2
        mulu.w    d2,d0
        move.w    d0,search_radius.l
        rts

prepare_record_action_range_com42_end:
        ifne    prepare_record_action_range_com42_end-prepare_record_action_range_com42-$104
        fail    "prepare_record_action_range_com42 size changed"
        endif
