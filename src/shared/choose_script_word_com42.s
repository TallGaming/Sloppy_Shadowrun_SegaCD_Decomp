; Test a scene byte and select one of two script words for the current record.
; COM_42.P +$22A4

        org     $00ff22a4

script_cursor           equ     $ffba0c
scene_bytes             equ     $ffb234
store_choice            equ     $ff2054

choose_script_word_com42:
        movea.l script_cursor.l,a0
        andi.l  #$ffff,d0
        addi.l  #scene_bytes,d0
        movea.l d0,a1
        move.w  (a0)+,d0
        cmp.b   (a1),d0
        beq.b   .equal
        move.w  2(a0),d0
        bra.b   .store
.equal:
        move.w  (a0),d0
.store:
        addq.l  #4,a0
        move.l  a0,script_cursor.l
        bra.w   store_choice
