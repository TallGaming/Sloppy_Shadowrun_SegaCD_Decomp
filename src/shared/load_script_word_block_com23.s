; Three scene commands supply a destination and the first word of a sixteen-word block.
; COM_23.P +$20E6, COM_24.P +$20E6

        org     $00ff20e6

scene_cursor            equ     $00ffb90c

load_script_word_block_com23:
        move.w  d0,(a3)+
        movea.l scene_cursor.l,a2
        move.w  #14,d6
.copy:
        move.w  (a2)+,(a3)+
        dbra    d6,.copy
        move.l  a2,scene_cursor.l
        rts
