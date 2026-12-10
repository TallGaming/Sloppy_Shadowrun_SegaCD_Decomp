; Update the record-choice auxiliary state for COM_23.
; COM_23.P [0x8700,0x87CE); 206 bytes in 2 game images.
; Use the current record-choice index and the overlay tables to update
; the choice state used by the option display. The matched record-choice
; buffers and the caller share this selection path. Table bounds remain
; unproven.

        org     $00ff8700

choice_index                   equ     $00ffc2b8
choice_subindex                equ     $00ffc2ba
choice_value_table             equ     $00ffc640
choice_state_a                 equ     $00ffc6a0
choice_state_b                 equ     $00ffc6a4
overlay_choice_table_a         equ     $00ffb232
overlay_choice_table_b         equ     $00ffb2a4
overlay_choice_table_c         equ     $00ffb324
overlay_choice_table_d         equ     $00ffb3a4
overlay_choice_state           equ     $00ffb90c

update_record_choice_auxiliary_state_com23:
        ; Select the auxiliary record-choice state.
        move.w    choice_index.l,d0
        beq.b     update_record_choice_auxiliary_state_com23_first_choice_case
        cmpi.w    #$1,d0
        beq.b     update_record_choice_auxiliary_state_com23_second_choice_case
        subq.w    #$2,d0
        movem.l   d0,-(a7)
        lsl.w     #$5,d0
        move.w    choice_subindex.l,d1
        lsl.w     #$1,d1
        add.w     d0,d1
        lea.l     choice_value_table.l,a1
        move.w    (a1,d1.w),d2
        andi.l    #$ffff,d2
        addi.l    #$210000,d2
        movea.l   d2,a1
        movem.l   (a7)+,d0
        lsl.w     #$4,d0
        move.w    choice_subindex.l,d1
        add.w     d1,d0
        lea.l     overlay_choice_table_d.l,a2
        clr.w     d1
        move.b    (a2,d0.w),d1
        lsl.w     #$1,d1
        move.w    (a1,d1.w),d0
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        move.l    d0,overlay_choice_state.l
        rts
update_record_choice_auxiliary_state_com23_first_choice_case:
        ; Handle the first choice case.
        movea.l   choice_state_a.l,a1
        lea.l     overlay_choice_table_b.l,a2
        bra.b     update_record_choice_auxiliary_state_com23_publish_choice_state
update_record_choice_auxiliary_state_com23_second_choice_case:
        ; Handle the second choice case.
        movea.l   choice_state_b.l,a1
        lea.l     overlay_choice_table_c.l,a2
update_record_choice_auxiliary_state_com23_publish_choice_state:
        ; Publish the selected choice state.
        move.w    choice_subindex.l,d0
        lsl.w     #$1,d0
        move.w    (a1,d0.w),d0
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        movea.l   d0,a1
        move.w    overlay_choice_table_a.l,d1
        lsl.w     #$3,d1
        add.w     choice_subindex.l,d1
        clr.w     d0
        move.b    (a2,d1.w),d0
        lsl.w     #$1,d0
        move.w    (a1,d0.w),d0
        andi.l    #$ffff,d0
        addi.l    #$210000,d0
        move.l    d0,overlay_choice_state.l
        rts

update_record_choice_auxiliary_state_com23_end:
        ifne    update_record_choice_auxiliary_state_com23_end-update_record_choice_auxiliary_state_com23-$ce
        fail    "update_record_choice_auxiliary_state_com23 size changed"
        endif
