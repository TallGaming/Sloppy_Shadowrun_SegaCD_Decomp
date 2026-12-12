; COM_23.P +$481C | 2 mapped copies.
; Reduce the active record byte by ten with saturation at zero.
; The separate setup path saves a continuation and initializes four records.

        org     $00ff481c

wait_tick                equ     $00ff314a
resume_turn              equ     $00ff4748
resume_record            equ     $00ff477a
resume_scene             equ     $00ff7d16
turn_state               equ     $00ffc3b2
active_record            equ     $00ffc3b4
turn_index               equ     $00ffc46c
scene_state              equ     $00ffc5b2
first_value              equ     $00ffc5ee
second_value             equ     $00ffc5ef
setup_mode               equ     $00ffc602
turn_flag                equ     $00ffc746
record_table             equ     $00ffc880

advance_scene_record_turn:
        clr.w   turn_flag.l
        movea.l active_record.l,a1
        move.b  $78(a1),d0
        subi.b  #$a,d0
        bpl.b   store_value
        clr.b   d0

store_value:
        move.b  d0,$78(a1)
        bsr.w   wait_tick
        bra.w   resume_record

check_state:
        subq.b  #$1,turn_state.l
        beq.w   advance_turn
        bsr.w   wait_tick
        bra.w   resume_record

advance_turn:
        addq.w  #$1,turn_index.l
        bsr.w   wait_tick
        bra.w   resume_turn

; Keep the intervening bytes in the original image.
        ds.b    130

initialize_records:
        clr.w   scene_state.l
        move.b  #$2,setup_mode.l
        move.l  #resume_scene,$2(a0)
        lea.l   record_table.l,a1
        move.b  $75(a1),first_value.l
        move.b  $76(a1),second_value.l
        move.w  #$3,d4

set_record_byte:
        move.b  #$b,$7c(a1)
        adda.l  #$80,a1
        dbra    d4,set_record_byte
        rts
