; Shadowrun Sega CD -- start centering the view on a record
;
; COM_10.P [0x4C60,0x4CDE), 126 bytes, in 31 COM overlays.
; A0 is the task record; A1 is the target record. Entry consumes the BSR
; return PC and stores it at A0+$38. Target bytes A1+$42/+$43 are grid X/Y.
; $21ABA2/$21ABA4 hold grid width/height; $21ABAE/$21ABB0 receive the
; calculated view origins, using margins 10/7 and width-20/height-14 limits.
; The helper at entry+$7E starts the centering task; entry-$F76 can yield.
; If $21ABAC is nonzero, return with A0+$38 retained. Otherwise publish it
; to A0+$02 and jump to it. The saved PC must remain valid across yields.
; D0-D2, A2 and condition codes change; helper side effects are not known.

        org     $00ff4c60

grid_width              equ     $0021aba2
grid_height             equ     $0021aba4
centering_active        equ     $0021abac
view_origin_x           equ     $0021abae
view_origin_y           equ     $0021abb0

start_record_centering:
        movem.l (a7)+,d1
        move.l  d1,$38(a0)
        clr.w   d0
        move.b  $42(a1),d0
        clr.w   view_origin_x.l
        cmpi.w  #$000a,d0
        bls.b   .vertical
        move.w  d0,d1
        subi.w  #$000a,d1
        move.w  grid_width.l,d2
        subi.w  #$0014,d2
        cmp.w   d1,d2
        bcc.b   .store_x
        move.w  d2,d1
.store_x:
        move.w  d1,view_origin_x.l
.vertical:
        clr.w   d0
        move.b  $43(a1),d0
        clr.w   view_origin_y.l
        cmpi.w  #7,d0
        bls.b   .start_task
        move.w  d0,d1
        subq.w  #7,d1
        move.w  grid_height.l,d2
        subi.w  #$000e,d2
        cmp.w   d1,d2
        bcc.b   .store_y
        move.w  d2,d1
.store_y:
        move.w  d1,view_origin_y.l
.start_task:
        bsr.w   start_record_centering+$7e
        bsr.w   start_record_centering-$f76
        tst.w   centering_active.l
        beq.b   .resume
        rts
.resume:
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

start_record_centering_end:
        ifne    start_record_centering_end-start_record_centering-$7e
        fail    "record centering size changed"
        endif
