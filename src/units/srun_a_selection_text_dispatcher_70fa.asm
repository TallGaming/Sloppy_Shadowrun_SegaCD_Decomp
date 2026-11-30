; Shadowrun Sega CD -- SRUN_A selection-text dispatcher at +0x70FA
;
; Canonical [0x70FA,0x717E), runtime $00FF70FA-$00FF717E. The panel paths
; at +0x6E2A and +0x70F4 call this entry with state prepared in $21ABxx.
; It sets the base field position to $C132 and dispatches on the byte at
; $21AB06. Values zero through three tail-branch to the existing +0x717E
; table-text renderer with the original selector. Values four and five
; render two selected records at adjacent field positions. Other values
; render records one, two and three in sequence, then tail-branch to +0x717E.
; The matched renderer consumes the local table at +0x72C2. Caller state and
; the local table/render path support inferred game-specific ownership;
; selector meanings remain unassigned. The +0x717E renderer body remains
; outside this source. Runtime behavior is unobserved.
;
; Exact bytes and the complete aligned instruction signature each occur once
; across the 46 hash-verified executable-bearing files.

        org     $00ff70fa

table_text_renderer     equ     $00ff717e
panel_selection_byte    equ     $0021ab06

srun_a_selection_text_dispatcher_70fa:
        move.w  #$c132,d5
        clr.w   d1
        move.b  panel_selection_byte.l,d1
        cmpi.w  #$0000,d1
        beq.w   table_text_renderer
        cmpi.w  #$0001,d1
        beq.w   table_text_renderer
        cmpi.w  #$0002,d1
        beq.w   table_text_renderer
        cmpi.w  #$0003,d1
        beq.w   table_text_renderer
        cmpi.w  #$0004,d1
        beq.w   srun_a_selection_text_dispatcher_four
        cmpi.w  #$0005,d1
        beq.w   srun_a_selection_text_dispatcher_five

        move.w  #$0001,d1
        bsr.w   table_text_renderer
        addi.w  #$0100,d5
        move.w  #$0002,d1
        bsr.w   table_text_renderer
        addi.w  #$0100,d5
        move.w  #$0003,d1
        bra.w   table_text_renderer

srun_a_selection_text_dispatcher_four:
        move.w  #$0001,d1
        bsr.w   table_text_renderer
        addi.w  #$0100,d5
        move.w  #$0002,d1
        bra.w   table_text_renderer

srun_a_selection_text_dispatcher_five:
        move.w  #$0002,d1
        bsr.w   table_text_renderer
        addi.w  #$0100,d5
        move.w  #$0003,d1
        bra.w   table_text_renderer

srun_a_selection_text_dispatcher_70fa_end:
        ifne    srun_a_selection_text_dispatcher_70fa_end-$00ff717e
        fail    "SRUN_A selection-text dispatcher size/layout changed"
        endif
