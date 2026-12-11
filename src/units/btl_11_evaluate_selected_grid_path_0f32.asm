; Evaluate the path from the current actor to the selected battle record.
; BTL_11.D +$0F32, vector slot $20. The routine samples sixteen grid points,
; ignores the current and selected records, and writes the result at $21AC1A.
; The record lookup and grid-point helper are separate, preserved routines.

        org     $00210f32

evaluate_selected_grid_path:
        movea.l $0021abda.l,a1
        move.w  $0021abe4.l,d0
        bsr.w   $00211062
        movea.l d0,a3
        clr.w   $0021ac1a.l
        clr.w   d2
        clr.w   d3
        move.b  $42(a1),d2
        move.b  $43(a1),d3
        clr.w   d0
        move.b  $42(a3),d0
        sub.w   d2,d0
        clr.w   d1
        move.b  $43(a3),d1
        sub.w   d3,d1
        swap    d0
        swap    d1
        clr.w   d0
        clr.w   d1
        asr.l   #4,d0
        asr.l   #4,d1
        swap    d2
        swap    d3
        clr.w   d2
        clr.w   d3
        move.w  $0021aba2.l,d7
        lsl.w   #1,d7
        move.w  #$f,d6
.scan:
        bsr.w   $00210ff2
        move.b  (a5),d5
        beq.b   .next
        cmpi.b  #$ff,d5
        beq.b   .blocked
        cmp.b   $1(a1),d5
        beq.b   .next
        cmp.b   $0021abe5.l,d5
        beq.b   .next
        cmpi.b  #$fe,d5
        beq.b   .check_cell
        cmpi.b  #$20,d5
        bcc.b   .next
        movem.l d5,-(a7)
        andi.l  #$ff,d5
        lsl.w   #7,d5
        addi.l  #$ffd000,d5
        movea.l d5,a6
        movem.l (a7)+,d5
        btst    #5,$7(a6)
        bne.b   .next
.check_cell:
        move.b  $1(a5),d5
        cmp.b   $00ffce01.l,d5
        bcc.b   .next
        move.w  #1,$0021ac1a.l
.next:
        dbra    d6,.scan
        rts
.blocked:
        move.w  #2,$0021ac1a.l
        rts

evaluate_selected_grid_path_end:
        ifne    evaluate_selected_grid_path_end-evaluate_selected_grid_path-$c0
        fail    "selected grid path size changed"
        endif
