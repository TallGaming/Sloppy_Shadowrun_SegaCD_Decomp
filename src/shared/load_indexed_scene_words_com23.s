; Read index and value pairs from Word RAM until the index is $FFFF.
; COM_23.P +$2390

        org     $00ff2390

scene_words             equ     $ffb45c

load_indexed_scene_words_com23:
        andi.l  #$ffff,d0
        addi.l  #$210000,d0
        movea.l d0,a1
        lea     scene_words.l,a2
.read:
        move.w  (a1)+,d0
        cmpi.w  #$ffff,d0
        beq.b   .done
        lsl.w   #1,d0
        move.w  (a1)+,(a2,d0.w)
        bra.b   .read
.done:
        rts
