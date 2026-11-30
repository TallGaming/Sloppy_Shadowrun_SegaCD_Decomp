; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S display-mode builder
;
; Canonical identity: SRUN_S.PRG [0x0618, 0x070A), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $010618-$01070A
; Entry evidence:     tail branch at +0x05C0 targets +0x0618. This routine
;                     builds mode-dependent output records through the local
;                     +0x07CA matrix-record builder and writes the parameter
;                     block beginning at $FF8058. The hardware fields' higher-
;                     level meanings are not established.
;
; Mode 2 also initializes and processes eight entries in the table at $1076A.
; The mode-specific paths poll the word at $14102 until it changes. Labels
; identify observed state, table and buffer accesses only.

        org     $00010618

display_mode_00010570          equ $00010570
display_status_00014102        equ $00014102
mode_two_entry_table_0001076a  equ $0001076a
display_parameter_table_0001070a equ $0001070a
display_register_block_00ff8058 equ $00ff8058
mode_two_output_buffer_00082000 equ $00082000
mode_one_output_buffer_000ac000 equ $000ac000
matrix_record_builder_000107ca equ $000107ca
mode_two_value                 equ 2
mode_one_value                 equ 1
table_index_last               equ 7
table_index_step               equ $80
table_value_step               equ $8000
display_offset_step            equ $800
display_parameter_shift        equ 3

srun_s_display_mode_builder:
        cmpi.w  #mode_two_value,(display_mode_00010570).l
        beq.b   .initialize_mode_two
        move.l  #$2400,d5
        bra.w   .apply_display_mode

.initialize_mode_two:
        move.w  #table_index_last,d0
        move.w  #$0000,d1
        moveq   #$00,d2
        lea.l   (mode_two_entry_table_0001076a).l,a1
        move.l  #$2400,d5

.mode_two_entry:
        move.l  d2,$4(a1)
        movem.l d0-d2/a1,-(a7)
        bsr.w   .apply_display_mode
        movem.l (a7)+,d0-d2/a1
        addi.w  #table_index_step,d1
        addi.l  #table_value_step,d2
        addi.l  #display_offset_step,d5
        dbra    d0,.mode_two_entry
        rts

.apply_display_mode:
        cmpi.w  #mode_one_value,(display_mode_00010570).l
        beq.w   .mode_one

        movem.l d5,-(a7)
        lea.l   (mode_two_output_buffer_00082000).l,a1
        bsr.w   matrix_record_builder_000107ca
        movem.l (a7)+,d5
        move.w  (display_status_00014102).l,d0
        move.w  (display_mode_00010570).l,d1
        lsl.w   #display_parameter_shift,d1
        lea.l   (display_parameter_table_0001070a).l,a1
        adda.w  d1,a1
        lea.l   (display_register_block_00ff8058).l,a2
        move.w  (a1)+,(a2)+
        move.w  #$2000,(a2)+
        move.w  (a1)+,(a2)+
        move.l  d5,d4
        lsr.l   #2,d4
        andi.w  #$fff8,d4
        move.w  d4,(a2)+
        move.w  #$0000,(a2)+
        move.w  (a1)+,(a2)+
        move.w  (a1)+,(a2)+
        move.w  #$0800,(a2)+
        bra.b   .wait_for_display_status

.mode_one:
        lea.l   (mode_one_output_buffer_000ac000).l,a1
        bsr.w   matrix_record_builder_000107ca
        move.w  (display_status_00014102).l,d0
        move.w  (display_mode_00010570).l,d1
        lsl.w   #display_parameter_shift,d1
        lea.l   (display_parameter_table_0001070a).l,a1
        adda.w  d1,a1
        lea.l   (display_register_block_00ff8058).l,a2
        move.w  (a1)+,(a2)+
        move.w  #$c000,(a2)+
        move.w  (a1)+,(a2)+
        move.w  #$8000,(a2)+
        move.w  #$0000,(a2)+
        move.w  (a1)+,(a2)+
        move.w  (a1)+,(a2)+
        move.w  #$b000,(a2)+

.wait_for_display_status:
        cmp.w   (display_status_00014102).l,d0
        beq.b   .wait_for_display_status
        rts

srun_s_display_mode_builder_end:
        ifne    srun_s_display_mode_builder_end-$0001070a
        fail    "SRUN_S display-mode builder size/layout changed"
        endif
