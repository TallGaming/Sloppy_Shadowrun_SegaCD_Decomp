; Shadowrun Sega CD -- initialize a display-row rotation record
;
; Canonical spans: SRUN_A.P [0x9C84,0x9CEA), SRUN_M.PRG [0x80BE,0x8124).
; A0 points to the task record. The shared state word selects a row group;
; two derived pointers delimit positions in the $FFC8B0 buffer. Record words
; at $1E, $22, $26 and $28 hold the rotation parameters.
; All branches are local; this source produces the same bytes at either entry.

        org     $00ff9c84

row_group_selector      equ     $00ffcf54
display_row_buffer      equ     $00ffc8b0

init_display_row_rotation_record:
        move.w  row_group_selector.l,d0
        addq.w  #2,d0
        lsl.w   #8,d0
        ori.w   #$0008,d0
        move.w  #$0f04,d2

        ; Derive the row offset and split the two packed endpoints.
        move.w  d0,d1
        move.w  d0,d4
        andi.w  #$ff00,d4
        lsr.w   #7,d4
        move.w  d4,$1e(a0)
        andi.w  #$00ff,d1
        move.w  d2,d3
        lsr.w   #8,d2
        andi.w  #$00ff,d3
        move.w  d3,$28(a0)
        move.w  #1,$22(a0)
        move.w  d2,d3
        sub.w   d1,d3
        subq.w  #1,d3
        move.w  d3,$26(a0)

        ; Store the two buffer positions in the task record.
        andi.w  #$ff00,d0
        lsr.w   #3,d0
        andi.l  #$0000ffff,d0
        addi.l  #display_row_buffer,d0
        move.l  d0,d3
        lsl.w   #1,d1
        add.w   d1,d0
        move.l  d0,$0a(a0)
        lsl.w   #1,d2
        add.w   d2,d3
        move.l  d3,$0e(a0)
        rts

init_display_row_rotation_record_end:
        ifne    init_display_row_rotation_record_end-init_display_row_rotation_record-$66
        fail    "display-row rotation record size changed"
        endif
