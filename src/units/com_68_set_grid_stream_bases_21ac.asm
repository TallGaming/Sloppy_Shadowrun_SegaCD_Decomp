; Set the three grid stream pointers and fall through to the matched setup at +$21CA.
; COM_68.P +$21AC. Opcode $25 uses the pointer at +$16B2.

        org     $00ff21ac

grid_stream_a              equ     $00ffcfb2
grid_stream_b              equ     $00ffcfb6
grid_mask                  equ     $00ffcfba

com_68_set_grid_stream_bases_21ac:
        move.l    #$224000,grid_stream_a.l
        move.l    #$22c000,grid_stream_b.l
        move.l    #$21e000,grid_mask.l
