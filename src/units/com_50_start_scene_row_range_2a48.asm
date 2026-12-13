; Use two packed script words to set up a row task with two cell pointers.
; COM_10.P +$2A48

        org     $00ff2a48

script_cursor           equ     $ffc40c
row_task                equ     $ff2ab8
register_task           equ     $ff3c38
rows                    equ     $ffc8b0

com_50_start_scene_row_range_2a48:
        movea.l script_cursor.l,a0
        move.w  (a0)+,d2
        move.l  a0,script_cursor.l
        lea     row_task.l,a1
        bsr.w   register_task
        bcc.b   .configure
        rts
.configure:
        move.w  d0,d1
        move.w  d0,d4
        andi.w  #$ff00,d4
        lsr.w   #7,d4
        move.w  d4,$1e(a1)
        andi.w  #$ff,d1
        move.w  d2,d3
        lsr.w   #8,d2
        andi.w  #$ff,d3
        move.w  d3,$28(a1)
        move.w  #1,$22(a1)
        move.w  d2,d3
        sub.w   d1,d3
        subq.w  #1,d3
        move.w  d3,$26(a1)

; Each row has 16 words. Both column indices are word offsets.
        andi.w  #$ff00,d0
        lsr.w   #3,d0
        andi.l  #$ffff,d0
        addi.l  #rows,d0
        move.l  d0,d3
        lsl.w   #1,d1
        add.w   d1,d0
        move.l  d0,$a(a1)
        lsl.w   #1,d2
        add.w   d2,d3
        move.l  d3,$e(a1)
        rts
