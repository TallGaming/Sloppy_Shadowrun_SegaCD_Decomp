; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S startup data processor
;
; Canonical identity: SRUN_S.PRG [0x15FE, 0x167E), LBA 82
; Runtime range:      $000115FE-$0001167E (Sub-CPU PRG load base $00010000)
; Entry evidence:     BSR.W from the local startup loop at file offset +0x00E4.
;
; This routine handles the startup command words at $000C0000. It copies seven
; words into a local table, then reads records from a selected area at $000C0200.
; A word value of $0D0A ends each record line. Other words are passed through
; the matched local record expander at $000112D2. Register and memory labels
; describe observed addresses; higher-level meanings are not established.

        org     $000115fe

command_word_000c0000       equ $000c0000
flag_byte_00ff800f          equ $00ff800f
copy_source_000c0066        equ $000c0066
copy_destination_0001119e  equ $0001119e
record_data_base_000c0200   equ $000c0200
record_data_offset_000c000e equ $000c000e
record_pointer_000c0006     equ $000c0006
record_count_000c000c       equ $000c000c
line_count_000c000a         equ $000c000a
record_line_terminator      equ $0d0a
record_expander_000112d2    equ $000112d2

srun_s_startup_data_processor:
        btst.b  #1,(command_word_000c0000).l
        bne.b   .process_records
        rts

.process_records:
        bset.b  #0,(flag_byte_00ff800f).l
        clr.w   (command_word_000c0000).l

        ; Copy the seven-word header used by the startup data path.
        lea.l   (copy_source_000c0066).l,a1
        lea.l   (copy_destination_0001119e).l,a2
        move.w  #$0006,d0
.copy_header_words:
        move.w  (a1)+,(a2)+
        dbra.w  d0,.copy_header_words

        ; Select the record block and load the pointer supplied by the caller.
        clr.l   d0
        move.w  (record_data_offset_000c000e).l,d0
        lea.l   (record_data_base_000c0200).l,a1
        adda.l  d0,a1
        movea.l (record_pointer_000c0006).l,a3
        move.w  (a1)+,d4
        move.w  d4,(record_count_000c000c).l
        subq.w  #$1,d4
        clr.w   d5

.read_record_word:
        move.w  (a1)+,d0
        cmpi.w  #record_line_terminator,d0
        beq.b   .finish_record_line
        movem.l d4-d5,-(a7)
        bsr.w   record_expander_000112d2
        movem.l (a7)+,d4-d5
        addq.w  #$1,d5
        bra.b   .read_record_word

.finish_record_line:
        move.w  d5,(line_count_000c000a).l
        clr.w   d5
        dbra.w  d4,.read_record_word

        bclr.b  #0,(flag_byte_00ff800f).l
        rts

srun_s_startup_data_processor_end:
        ifne    srun_s_startup_data_processor_end-$0001167e
        fail    "SRUN_S startup data processor size/layout changed"
        endif
