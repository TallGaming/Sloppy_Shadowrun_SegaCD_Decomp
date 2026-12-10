; Shadowrun Sega CD -- SRUN_A.P state-option list at +0xA5E4
;
; Canonical [0xA5E4,0xA692), 174 bytes; main-CPU base $FF0000.
; The mapped caller at +0xA420 enters this routine. It builds a compact
; state list and calls the matched state-table index lookup at +0xA6E0.
; State, list and display bounds and runtime behavior remain unproven.

        org     $00ffa5e4

display_buffer                 equ     $00204400
overlay_state_table            equ     $00ffa9e2
state_record_index             equ     $00ffbd34
current_state_value            equ     $00ffbfe6
display_column                 equ     $00ffc35c
display_row                    equ     $00ffc35e
saved_column                   equ     $00ffcd8e
saved_row                      equ     $00ffcd90
option_state_a                 equ     $00ffcd9c
option_state_b                 equ     $00ffcd9e
option_state_c                 equ     $00ffcd9f
option_display_code            equ     $00ffcda0
state_value                    equ     $00ffcdba
compact_state_list             equ     $00ffcdea
queue_asset_transfer           equ     $00ff3536
lookup_state_table_index       equ     $00ffa6e0

srun_a_state_option_list_a5e4:
        ; Save display coordinates and read the state.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        move.w    current_state_value.l,d0
        lsl.w     #$1,d0
        lea.l     state_value.l,a2
        move.w    (a2,d0.w),d2
        lea.l     display_buffer.l,a1
        move.w    #$a000,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        cmpi.w    #$2,current_state_value.l
        bne.b     srun_a_state_option_list_a5e4_prepare_state_scan
        move.w    state_record_index.l,d7
        bclr      d7,d2
srun_a_state_option_list_a5e4_prepare_state_scan:
        ; Prepare the compact state list.
        lea.l     compact_state_list.l,a3
        move.w    #$f,d4
        clr.w     d5
srun_a_state_option_list_a5e4_scan_state_bits:
        ; Process the next state bit.
        lsr.w     #$1,d2
        bcc.b     srun_a_state_option_list_a5e4_advance_state_bit
        bsr.w     queue_asset_transfer
        move.b    #$f,d3
        sub.b     d4,d3
        move.b    d3,(a3)+
        add.w     d6,d0
        addq.w    #$1,d5
srun_a_state_option_list_a5e4_advance_state_bit:
        ; Advance to the next state bit.
        adda.w    d6,a1
        dbra      d4,srun_a_state_option_list_a5e4_scan_state_bits
        move.b    #$ff,(a3)
        move.w    d5,$42(a0)
        move.w    saved_column.l,d0
        lsl.w     #$1,d0
        move.b    d0,option_state_b.l
        lsl.w     #$1,d5
        move.b    d5,option_state_c.l
        lea.l     overlay_state_table.l,a2
        move.w    (a2,d5.w),option_state_a.l
        move.w    #$e500,option_display_code.l
        ; Resolve the current state list index.
        bsr.w     lookup_state_table_index
        rts

srun_a_state_option_list_a5e4_end:
        ifne    srun_a_state_option_list_a5e4_end-$00ffa692
        fail    "SRUN_A state-option list size changed"
        endif
