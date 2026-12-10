; Initialize a scene target record from the current record grid coordinates
; and the scene choice table. The table is outside this source. The existing
; allocator and grid helper remain separate.
;
; COM_23.P file+$99f6; 106 code bytes.
; Mapped callers, canonical copies and all control-flow targets were checked.
; External helper bodies and data are outside this source.

        org     $00ff99f6

scene_choice_table             equ     $00ff9a60
existing_helper_3064           equ     $00ff3064
existing_helper_5f2c           equ     $00ff5f2c


; Entry.
start_scene_target_record_com23:
        lea.l     $ff9acc.l,a1
        bsr.w     existing_helper_3064
        bcc.b     start_scene_target_record_com23_initialize_target
        rts

; Initialize target.
start_scene_target_record_com23_initialize_target:
        move.l    a0,$30(a1)
        move.b    #$ff,$2c(a0)
        move.b    $75(a0),d0
        move.b    $76(a0),d1
        move.b    d0,$75(a1)
        move.b    d1,$76(a1)
        move.b    #$a3,$6(a1)
        clr.b     $8(a1)
        move.w    $ffc3cc.l,d0
        subq.w    #$1,d0
        move.b    scene_choice_table(pc,d0.w),$9(a1)
        lsl.w     #$1,d0
        move.w    d0,d1
        lsl.w     #$2,d0
        add.w     d1,d0
        lea.l     $ff9a64.l,a2
        adda.w    d0,a2
        move.l    a2,$34(a1)
        move.w    #$100,$22(a1)
        movem.l   a0,-(a7)
        movea.l   a1,a0
        bsr.w     existing_helper_5f2c
        movem.l   (a7)+,a0
        rts
