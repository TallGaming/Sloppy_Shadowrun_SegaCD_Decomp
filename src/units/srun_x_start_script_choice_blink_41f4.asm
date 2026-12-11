 ; Start the blinking choice record for a script task.
 ; SRUN_X.P [0x41F4,0x4226). The matched stream task calls this
 ; initializer; the allocation helper and callback remain separate.

        org     $00ff41f4

blink_choice_callback   equ $00ff4226
allocate_record         equ $00ff2396

srun_x_start_script_choice_blink_41f4:
        lea.l   blink_choice_callback.l,a1
        bsr.w   allocate_record
        bcc.b   .initialize
        rts
.initialize:
        move.l  a0,$30(a1)
        move.b  #$ff,$2d(a0)
        move.w  #$118,$a(a1)
        move.w  #$150,$e(a1)
        move.w  #$b,$8(a1)
        move.w  #$100,$22(a1)
        rts
