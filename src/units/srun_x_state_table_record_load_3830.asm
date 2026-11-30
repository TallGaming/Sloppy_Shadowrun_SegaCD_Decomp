; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X state table record load
;
; Canonical identity: SRUN_X.P [0x3830, 0x3866), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF3830-$FF3866
; Entry evidence:     direct BSR.W callers at +0x352C, +0x3578, +0x3646 and
;                     +0x3694, spanning both local command/state paths.
;
; The routine scales the word at $FFCE76 by eight, adds it to the table base
; pointer at $FFCE9E, and copies one 8-byte row into the state fields spanning
; $FFCE78-$FFCE7F. Row and field meanings remain unknown. The caller at +0x34FA
; stores a byte-sized value in $FFCE76 before the queued callback reaches this
; loader at +0x352C.

        org     $00ff3830

state_table_index_00ffce76    equ $00ffce76
state_table_base_00ffce9e     equ $00ffce9e
state_row_word_00ffce78       equ $00ffce78
state_row_byte_00ffce7a       equ $00ffce7a
state_row_byte_00ffce7b       equ $00ffce7b
state_row_byte_00ffce7c       equ $00ffce7c
state_row_byte_00ffce7d       equ $00ffce7d
state_row_word_00ffce7e       equ $00ffce7e
state_row_shift               equ 3

srun_x_state_table_record_load:
        move.w  (state_table_index_00ffce76).l,d0
        lsl.w   #state_row_shift,d0
        movea.l (state_table_base_00ffce9e).l,a1
        adda.w  d0,a1
        move.w  (a1)+,(state_row_word_00ffce78).l
        move.b  (a1)+,(state_row_byte_00ffce7a).l
        move.b  (a1)+,(state_row_byte_00ffce7b).l
        move.b  (a1)+,(state_row_byte_00ffce7c).l
        move.b  (a1)+,(state_row_byte_00ffce7d).l
        move.w  (a1)+,(state_row_word_00ffce7e).l
        rts

srun_x_state_table_record_load_end:
        ifne    srun_x_state_table_record_load_end-$00ff3866
        fail    "SRUN_X state table record load size/layout changed"
        endif
