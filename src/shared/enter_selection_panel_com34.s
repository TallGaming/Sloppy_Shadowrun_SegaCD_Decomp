; Save the caller and enter the selection panel.
; COM_34.P [$5a88,$5a94)  |  12 bytes  |  entry evidence +$a5e0

        org      $00ff5a88

selection_panel_wait           equ     $00ff5ab0

enter_selection_panel_com34:
        ; The panel wait loop expects the caller in the record at offset $38.
        movem.l  (a7)+,d0
        move.l   d0,$38(a0)
        bra.w    selection_panel_wait
