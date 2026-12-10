; Convert the record's two scene-position words to grid coordinates.
; Subtract $80 and divide each unsigned 16-bit coordinate by 16.

        org     $00ff81be

record_to_grid_coordinates:
        move.w  $a(a0),d0
        subi.w  #$80,d0
        andi.l  #$ffff,d0
        lsr.w   #4,d0
        move.w  $e(a0),d1
        subi.w  #$80,d1
        andi.l  #$ffff,d1
        lsr.w   #4,d1
        rts
