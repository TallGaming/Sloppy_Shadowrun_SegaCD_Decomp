; Script command $50 starts the option panel task in SRUN_M.PRG.
; SRUN_M.PRG +$2D96

        org     $00ff2d96

script_cursor           equ     $00ffc40c
script_wait             equ     $00ffc414
panel_callback          equ     $00ff2e4c
register_task           equ     $00ff5232
apply_panel_data        equ     $00ff5dca
start_panel_task        equ     $00ff3072

srun_m_start_script_option_panel_2d96:
        move.b  #$0f,$ffc3bc.l
        lea     panel_callback.l,a1
        bsr.w   register_task
        bcc.b   .read_panel
        rts

; Consume five words after the command argument. The last word
; selects a location relative to the game state at $FFBD00.
.read_panel:
        movea.l script_cursor.l,a0
        move.w  d0,$44(a1)
        move.w  (a0)+,$34(a1)
        move.w  (a0)+,$0a(a1)
        move.w  (a0)+,d0
        addi.w  #$e000,d0
        move.w  d0,$0e(a1)
        move.w  (a0)+,$50(a1)
        clr.w   $ffc020.l
        move.w  (a0)+,d0
        andi.l  #$ffff,d0
        addi.l  #$ffbd00,d0
        move.l  d0,$52(a1)
        move.l  a0,script_cursor.l
        move.w  #$ffff,script_wait.l

; Mode 2 supplies a single descriptor. Other modes use two.
        cmpi.w  #2,$ffc448.l
        beq.b   .mode_two
        lea     $ff1c5e.l,a2
        move.b  #2,d0
        bsr.w   apply_panel_data
        lea     $ff33d4.l,a2
        move.b  #3,d0
        bsr.w   apply_panel_data
        bra.b   .flags
.mode_two:
        lea     $ff33f4.l,a2
        move.b  #3,d0
        bsr.w   apply_panel_data
.flags:
        tst.w   $50(a1)
        beq.b   .done
        btst    #1,$51(a1)
        beq.b   .start
        move.w  #1,$46(a1)
.start:
        movem.l a0,-(a7)
        movea.l a1,a0
        bsr.w   start_panel_task
        movem.l (a7)+,a0
.done:
        rts
