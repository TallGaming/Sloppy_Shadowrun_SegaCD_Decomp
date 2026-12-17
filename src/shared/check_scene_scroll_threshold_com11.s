; Set the scroll flag when the actor reaches the threshold in its travel direction.
; COM_11.P [$8726,$879e)  |  120 bytes  |  entry evidence +$8514
; A0 points to the task record. Calls use the COM_11 RAM layout.

        org      $00ff8726

view_column                    equ     $0021ab9f
view_row                       equ     $0021aba1

check_scene_scroll_threshold_com11:
        ; Test the signed high words. Horizontal movement takes priority.
        clr.b    $2c(a0)
        tst.w    $12(a0)
        bne.b    .horizontal
        tst.w    $16(a0)
        bne.b    .vertical
        rts

.vertical:
        bpl.b    .down
        move.b   #$7,d0
        add.b    view_row.l,d0
        cmp.b    $43(a0),d0
        bcs.w    .done
        move.b   #$1,$2c(a0)
        bra.b    .done

.down:
        move.b   #$7,d0
        add.b    view_row.l,d0
        cmp.b    $43(a0),d0
        bhi.b    .done
        move.b   #$1,$2c(a0)
        bra.b    .done

.horizontal:
        bpl.b    .right
        move.b   #$a,d0
        add.b    view_column.l,d0
        cmp.b    $42(a0),d0
        bcs.b    .done
        move.b   #$1,$2c(a0)
        bra.b    .done

.right:
        move.b   #$a,d0
        add.b    view_column.l,d0
        cmp.b    $42(a0),d0
        bhi.b    .done
        move.b   #$1,$2c(a0)

.done:
        rts
