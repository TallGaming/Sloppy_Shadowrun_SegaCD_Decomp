; Submit the scene panel and release the script wait flag.
; SRUN_M.PRG [$3eca,$3ef6)  |  44 bytes  |  entry evidence +$3e86

        org      $00ff3eca

panel_image                    equ     $00224000
yield_record                   equ     $00ff5334
submit_frame                   equ     $00ff561a
script_wait                    equ     $00ffc414

finish_scene_panel_transfer_srunm:
        ; The table handler registers this task before issuing the scene request.
        bsr.w    yield_record
        movea.l  #panel_image,a1
        move.w   #$9800,d0
        move.w   #$780,d1
        bsr.w    submit_frame
        bsr.w    yield_record

        ; Mark the panel record and let script execution continue.
        move.b   #$80,$6(a0)
        clr.b    script_wait.l
        bsr.w    yield_record
        rts
