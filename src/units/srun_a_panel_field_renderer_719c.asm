; Shadowrun Sega CD -- SRUN_A panel-field renderer at +0x719C
;
; Canonical [0x719C,0x726C), runtime $00FF719C-$00FF726C. Both the record
; display path at +0x6E26 and the alternate panel path at +0x70CE call this
; routine after preparing the overlay-local $21ABxx fields. It renders fixed
; field positions through the preserved +0x7DE2/+0x7E52/+0x7E62 helpers, maps
; two byte indexes through the local tables at +0x72E6 and +0xAFD6, stages
; several related fields at $21AD8E-$21AD94 for the existing +0xB03C mapper,
; then renders a four-byte sequence through +0x726C. The caller contexts and
; private state transfer support inferred game-specific ownership. The exact
; meanings of fields, tables and displayed values are not assigned. All
; referenced helper bodies remain outside this source. Runtime is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff719c

field_position_helper   equ     $00ff7e52
digit_field_helper      equ     $00ff7de2
table_byte_helper       equ     $00ff7e62
state_value_mapper      equ     $00ffb03c
byte_sequence_helper    equ     $00ff726c
field_index_table       equ     $00ff72e6
value_index_table       equ     $00ffafd6

srun_a_panel_field_renderer_719c:
        move.w  #$c10c,d5
        bsr.w   field_position_helper

        move.w  #$c218,d5
        move.b  $0021ab02.l,d0
        andi.l  #$000000ff,d0
        move.w  #$0002,d4
        bsr.w   digit_field_helper

        move.w  #$c318,d5
        clr.w   d0
        move.b  $0021ab03.l,d0
        lea     field_index_table.l,a1
        move.b  (a1,d0.w),d0
        bsr.w   table_byte_helper

        move.w  #$c224,d5
        move.b  $0021ab07.l,d0
        andi.l  #$000000ff,d0
        move.w  #$0002,d4
        bsr.w   digit_field_helper

        move.w  #$c324,d5
        clr.w   d1
        move.b  $0021ab04.l,d1
        lea     value_index_table.l,a4
        clr.l   d0
        move.b  (a4,d1.w),d0
        move.l  $0021ab08.l,$0021ad8e.l
        move.w  $0021ab10.l,$0021ad92.l
        move.b  $0021ab12.l,$0021ad94.l
        movem.l d0,-(sp)
        bsr.w   state_value_mapper
        movem.l (sp)+,d0
        add.w   d1,d0
        move.w  #$0001,d4
        bsr.w   digit_field_helper

        move.w  #$c41a,d5
        clr.l   d0
        move.b  $0021ab0d.l,d0
        move.w  #$0001,d4
        bsr.w   digit_field_helper

        lea     $0021ab08.l,a4
        move.w  #$c510,d5
        move.w  #$0003,d6
srun_a_panel_field_renderer_sequence:
        move.b  (a4)+,d0
        bsr.w   byte_sequence_helper
        addi.w  #$0100,d5
        dbra    d6,srun_a_panel_field_renderer_sequence
        rts

srun_a_panel_field_renderer_719c_end:
        ifne    srun_a_panel_field_renderer_719c_end-$00ff726c
        fail    "SRUN_A panel-field renderer size/layout changed"
        endif
