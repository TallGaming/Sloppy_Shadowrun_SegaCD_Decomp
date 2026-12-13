; Classes 2 through 4 clear visit bits 13 through 15 after the flag update.
; SRUN_M.PRG +$24F0

        org     $00ff24f0

group_flags             equ     $ffbec6
flag_word               equ     $ffbd9a
update_flag             equ     $ff252a
visits                  equ     $ffbd9e

update_group_visit_flags:
        lea     group_flags.l,a1
        lea     flag_word.l,a2
        movem.l d0,-(a7)
        bsr.w   update_flag
        movem.l (a7)+,d0
        lsr.w   #8,d0
        cmpi.w  #2,d0
        bcs.b   .done
        cmpi.w  #5,d0
        bcc.b   .done
        addi.w  #11,d0
        move.w  visits.l,d1
        bclr    d0,d1
        move.w  d1,visits.l
.done:
        rts
