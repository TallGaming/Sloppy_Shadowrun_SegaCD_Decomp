; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S status record handler
;
; Canonical identity: SRUN_S.PRG [0x153C, 0x1596), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $010000
; Runtime range:      $01153C-$011596
; Entry evidence:     begins immediately after the independent RTS at +0x153A;
;                     consumes status bit 3 and stream/output pointers from the
;                     SubCPU shared command block. The outer dispatch and the
;                     code that asserts bit 3 are outside this module or remain
;                     unidentified.
;
; This handler clears status bit 3, saves the mode word, and reads 16-bit words
; from the supplied stream. A leading high byte $23 returns without consuming
; the word. During the loop, high-byte $0D is skipped, while $24 and $23 end the
; stream. Other words are passed to the local record expander at +0x167E. The
; token names and higher-level record meanings are not established.

        org     $0001153c

command_status_00080000       equ $00080000
record_stream_00080054        equ $00080054
record_mode_00080058          equ $00080058
saved_record_mode_000141a0    equ $000141a0
record_output_00080036         equ $00080036
record_expander_0001167e       equ $0001167e

stream_start_marker           equ $23
stream_end_marker             equ $24
carriage_return_marker        equ $0d
status_bit                    equ 3

srun_s_status_record_handler:
        move.w  (command_status_00080000).l,d0
        bclr    #status_bit,d0
        move.w  d0,(command_status_00080000).l
        movea.l (record_stream_00080054).l,a1
        move.w  (record_mode_00080058).l,(saved_record_mode_000141a0).l
        movea.l (record_output_00080036).l,a3

        ; A leading '#' ends the stream without advancing its pointer.
        move.w  (a1),d0
        lsr.w   #8,d0
        cmpi.b  #stream_start_marker,d0
        beq.w   .finish

.read_word:
        move.w  (a1)+,d0
        move.w  d0,d3
        lsr.w   #8,d3
        cmpi.b  #carriage_return_marker,d3
        beq.b   .read_word
        cmpi.b  #stream_end_marker,d3
        beq.w   .finish
        cmpi.b  #stream_start_marker,d3
        beq.w   .finish

        bra.w   .dispatch_record

.finish:
        rts

.dispatch_record:
        bsr.w   record_expander_0001167e
        bra.b   .read_word

srun_s_status_record_handler_end:
        ifne    srun_s_status_record_handler_end-$00011596
        fail    "SRUN_S status record handler size/layout changed"
        endif
