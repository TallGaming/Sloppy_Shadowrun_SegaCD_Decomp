; Build one value panel according to the selected-record mode.
; COM_10.P [0x5E10,0x5E9A); 30 identical overlay copies.
;
; Byte $21AC17 selects word $21AC36 or $21AC34 and the associated display
; attributes. These words derive from selected-record byte +$44. The panel
; at table offset $84 receives byte +$02 and words +$04/+$06/+$10/+$1C;
; the panel at offset $A8 receives word +$04. Word $21ABF0 supplies the
; value for a separate renderer. D0, D1, D4, D5, A3 and condition codes
; can change; other helper effects are not established.
; External calls relative to entry: +$366 selects a display base, -$2E7C
; queues the panel index, and +$3DC renders the value in D1.W.

        org     $00ff5e10

display_pointer_table   equ     $00ffce86
selected_record_mode    equ     $0021ac17
first_record_value      equ     $0021ac34
second_record_value     equ     $0021ac36
rendered_value          equ     $0021abf0

build_mode_selected_value_display:
        move.w  #$0084,d0
        move.w  second_record_value.l,d1
        move.w  #$c294,d4
        move.w  #1,d5
        tst.b   selected_record_mode.l
        beq.b   .selected
        move.w  first_record_value.l,d1
        move.w  #$c280,d4
        move.w  #0,d5
.selected:
        bsr.w   build_mode_selected_value_display+$366
        movem.l d5,-(a7)
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.b  d1,$02(a3)
        move.w  d5,$04(a3)
        move.w  d4,$06(a3)
        movem.l d5,-(a7)
        lsl.w   #1,d1
        add.w   d1,d5
        move.w  d5,$10(a3)
        movem.l (a7)+,d5
        addi.w  #$0100,d5
        move.w  d5,$1c(a3)
        addi.w  #$0014,d5
        lsr.w   #2,d0
        bsr.w   build_mode_selected_value_display-$2e7c
        move.w  rendered_value.l,d1
        bsr.w   build_mode_selected_value_display+$3dc
        movem.l (a7)+,d5

        ; Publish the saved base in the second panel record.
        move.w  #$00a8,d0
        movea.l display_pointer_table.l,a3
        movea.l 0(a3,d0.w),a3
        move.w  d5,$04(a3)
        rts

build_mode_selected_value_display_end:
        ifne    build_mode_selected_value_display_end-build_mode_selected_value_display-$8a
        fail    "mode-selected value display size changed"
        endif
