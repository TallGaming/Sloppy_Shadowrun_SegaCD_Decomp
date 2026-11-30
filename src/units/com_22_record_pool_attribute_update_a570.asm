; Shadowrun (Sega CD, Compile, 1996) -- COM_22 record-pool attribute update
;
; Canonical identity: COM_22.P [0xA570, 0xA602), LBA 3874
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FFA570-$FFA602
; Entry evidence:     pointer-table entry 17 at file offset 0xA4AA contains
;                     $FFA570. The table at [0xA466,0xA4AE) is indexed and
;                     dispatched through at +0x1BF8 (LSL.W #2, indexed load,
;                     JMP (A2)); +0x1C06 has a second dispatch path.
;
; The routine reads a word through the address supplied in D0, then scans 32
; records at $FFD000 with a $80-byte stride. Matching records have byte $47
; and byte $40 equal to 6, with bit 5 clear at byte $07. It writes four
; constant bytes to offsets $48, $4D, $54, and $50; the values depend on the
; word read through D0. Record and field meanings remain unverified.

        org     $00ffa570

com22_record_pool_00ffd000       equ $00ffd000
com22_record_count_minus_one     equ $001f
com22_record_stride              equ $0080
com22_record_match_value         equ $06
com22_record_gate_offset_a       equ $47
com22_record_gate_offset_b       equ $40
com22_record_flags_offset        equ $07
com22_record_flags_block_mask    equ $20
com22_record_output_offset_a     equ $48
com22_record_output_offset_b     equ $4d
com22_record_output_offset_c     equ $54
com22_record_output_offset_d     equ $50
com22_record_word_zero_value     equ $00
com22_record_word_nonzero_value  equ $01
com22_record_profile_a_value_a   equ $05
com22_record_profile_a_value_b   equ $04
com22_record_profile_a_value_c   equ $06
com22_record_profile_a_value_d   equ $03
com22_record_profile_b_value_a   equ $08
com22_record_profile_b_value_b   equ $07
com22_record_profile_b_value_c   equ $08
com22_record_profile_b_value_d   equ $06

com22_record_pool_attribute_update:
        movea.l d0,a1
        move.w  (a1),d0
        beq.b   .profile_b
        lea.l   (com22_record_pool_00ffd000).l,a1
        move.w  #com22_record_count_minus_one,d6
.profile_a_loop:
        cmpi.b  #com22_record_match_value,com22_record_gate_offset_a(a1)
        bne.b   .profile_a_next
        cmpi.b  #com22_record_match_value,com22_record_gate_offset_b(a1)
        bne.b   .profile_a_next
        btst.b  #5,com22_record_flags_offset(a1)
        bne.b   .profile_a_next
        move.b  #com22_record_profile_a_value_a,com22_record_output_offset_a(a1)
        move.b  #com22_record_profile_a_value_b,com22_record_output_offset_b(a1)
        move.b  #com22_record_profile_a_value_c,com22_record_output_offset_c(a1)
        move.b  #com22_record_profile_a_value_d,com22_record_output_offset_d(a1)
.profile_a_next:
        adda.l  #com22_record_stride,a1
        dbra    d6,.profile_a_loop
        rts

.profile_b:
        lea.l   (com22_record_pool_00ffd000).l,a1
        move.w  #com22_record_count_minus_one,d6
.profile_b_loop:
        cmpi.b  #com22_record_match_value,com22_record_gate_offset_a(a1)
        bne.b   .profile_b_next
        cmpi.b  #com22_record_match_value,com22_record_gate_offset_b(a1)
        bne.b   .profile_b_next
        btst.b  #5,com22_record_flags_offset(a1)
        bne.b   .profile_b_next
        move.b  #com22_record_profile_b_value_a,com22_record_output_offset_a(a1)
        move.b  #com22_record_profile_b_value_b,com22_record_output_offset_b(a1)
        move.b  #com22_record_profile_b_value_c,com22_record_output_offset_c(a1)
        move.b  #com22_record_profile_b_value_d,com22_record_output_offset_d(a1)
.profile_b_next:
        adda.l  #com22_record_stride,a1
        dbra    d6,.profile_b_loop
        rts

com22_record_pool_attribute_update_end:
        ifne    com22_record_pool_attribute_update_end-$00ffa602
        fail    "COM_22 record-pool attribute update size/layout changed"
        endif
