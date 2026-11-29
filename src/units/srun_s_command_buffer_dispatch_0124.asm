; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S command-buffer handler
;
; Canonical identity: SRUN_S.PRG [0x0124, 0x0166), LBA 82
; Runtime range:      $00010124-$00010166 (Sub-CPU PRG load base $00010000)
; Entry evidence:     BSR.W from the local startup loop at file offset +0x00E0.
;
; If bit 0 of the word at $000C0000 is clear, return immediately. Otherwise
; clear that word, set bit 0 at $00FF800F, load the command index and pointer,
; select an eight-byte table entry at $00011B38, call the absolute-short
; service at $005F3A, clear the flag bit and return. The table-entry and service
; meanings remain unverified, so labels describe only the observed addresses.

        org     $00010124

command_word_000c0000       equ $000c0000
command_index_word_000c0002 equ $000c0002
command_pointer_000c0006    equ $000c0006
sub_flag_byte_00ff800f      equ $00ff800f
command_table_00011b38      equ $00011b38
absolute_short_service      equ $00005f3a

srun_s_command_buffer_handler:
        btst.b  #0,(command_word_000c0000).l
        bne.b   .process_command
        rts

.process_command:
        clr.w   (command_word_000c0000).l
        bset.b  #0,(sub_flag_byte_00ff800f).l
        move.w  (command_index_word_000c0002).l,d0
        movea.l (command_pointer_000c0006).l,a1
        lsl.w   #3,d0
        lea.l   (command_table_00011b38).l,a0
        adda.w  d0,a0
        move.w  #$0000,d0
        jsr     (absolute_short_service).w
        bclr.b  #0,(sub_flag_byte_00ff800f).l
        rts

srun_s_command_buffer_handler_end:
        ifne    srun_s_command_buffer_handler_end-$00010166
        fail    "SRUN_S command-buffer handler size/layout changed"
        endif
