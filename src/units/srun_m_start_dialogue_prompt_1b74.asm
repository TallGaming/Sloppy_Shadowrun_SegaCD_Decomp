; SRUN_M.PRG +$1B74 | 1 mapped copy.
; The page break command registers a blinking prompt.
; Link it to the dialogue task and set the parent byte at +$2D.

        org     $00ff1b74

blink_prompt             equ     $00ff1ba6
create_task              equ     $00ff5232

start_dialogue_prompt:
        lea.l   blink_prompt.l,a1
        bsr.w   create_task
        bcc.b   link_prompt
        rts

link_prompt:
        move.l  a0,$30(a1)
        move.b  #$ff,$2d(a0)
        move.w  #$1a8,$a(a1)
        move.w  #$150,$e(a1)
        move.w  #$b,$8(a1)
        move.w  #$100,$22(a1)
        rts
