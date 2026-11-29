; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S startup token parser
;
; Canonical identity: SRUN_S.PRG [0x123C, 0x12D2), LBA 82
; Runtime range:      $0001123C-$000112D2 (Sub-CPU PRG load base $00010000)
; Entry evidence:     BSR.W from the local startup loop at file offset +0x00E8.
;
; When bit 2 of the word at $000C0000 is set, this routine copies seven header
; words from $000C0066 to $0001119E, then loads an input pointer and output
; base and handles marker bytes in the input stream. The
; existing four-byte veneer at $00011238 branches to the matched record
; expander at $000112D2; that veneer remains outside this authored range.
; Labels below describe literal addresses/tokens and observed operations.

        org     $0001123c

command_word_000c0000          equ $000c0000
flag_byte_00ff800f             equ $00ff800f
header_source_000c0066          equ $000c0066
header_destination_0001119e     equ $0001119e
parser_input_pointer_000c0016  equ $000c0016
parser_output_base_000d0000    equ $000d0000
parser_special_byte_000111a2   equ $000111a2
record_expansion_veneer_0011238 equ $00011238

srun_s_startup_token_parser:
        btst.b  #2,(command_word_000c0000).l
        bne.b   .process_input
        rts

.process_input:
        bset.b  #0,(flag_byte_00ff800f).l
        clr.w   (command_word_000c0000).l

        ; Copy the seven-word header before reading the input stream.
        lea.l   (header_source_000c0066).l,a1
        lea.l   (header_destination_0001119e).l,a2
        move.w  #$0006,d0
.copy_header_words:
        move.w  (a1)+,(a2)+
        dbra.w  d0,.copy_header_words

        movea.l (parser_input_pointer_000c0016).l,a1
        lea.l   (parser_output_base_000d0000).l,a3

        ; A leading '#' word is a terminator for this input block.
        move.w  (a1),d0
        lsr.w   #8,d0
        cmpi.b  #$23,d0
        beq.w   .finish

.read_input_word:
        move.w  (a1)+,d0
        move.w  d0,d3
        lsr.w   #8,d3

        ; The 'c' marker stores the low nibble-derived byte separately.
        cmpi.b  #$63,d3
        beq.w   .handle_c_marker

        ; Ignore carriage-return markers in the input stream.
        cmpi.b  #$0d,d3
        beq.b   .read_input_word

        ; '$' and '#' finish the block. '!' has a two-word skip form.
        cmpi.b  #$24,d3
        beq.w   .finish
        cmpi.b  #$23,d3
        beq.w   .finish
        cmpi.b  #$21,d3
        beq.w   .handle_bang_marker

        ; Preserve the existing local veneer and its transfer to +0x12D2.
        bsr.b   record_expansion_veneer_0011238
        bra.b   .read_input_word

.handle_c_marker:
        lsr.b   #4,d0
        move.b  d0,(parser_special_byte_000111a2).l
        bra.b   .read_input_word

.handle_bang_marker:
        cmpi.b  #$ff,d0
        beq.b   .read_input_word
        addq.l  #4,a1
        bra.b   .read_input_word

.finish:
        bclr.b  #0,(flag_byte_00ff800f).l
        rts

srun_s_startup_token_parser_end:
        ifne    srun_s_startup_token_parser_end-$000112d2
        fail    "SRUN_S startup token parser size/layout changed"
        endif
