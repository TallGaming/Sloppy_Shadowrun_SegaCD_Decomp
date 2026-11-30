; Shadowrun (Sega CD, Compile, 1996) -- COM_31 record-pool continuation select
;
; Canonical identity: COM_31.P [0xA4DE, 0xA516), LBA 3970
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FFA4DE-$FFA516
; Entry evidence:     pointer-table entry 7 at file offset 0xA4D0 contains
;                     $FFA4DE. The table [0xA4B4,0xA4D4) is indexed by the
;                     byte at $01(A2) and called indirectly at +0x8A6E-$8A78.
;
; The routine scans up to 32 $80-byte records beginning at $FFD000 for a
; record whose byte $47 is 3 and byte $44 is zero. If none is found, it uses
; the record at $FFD080. It copies the longword at offset $02 to offset $38,
; then stores $FFA516 at offset $02. The record fields' meanings remain
; unverified.

        org     $00ffa4de

com31_record_pool_00ffd000            equ $00ffd000
com31_record_pool_fallback_00ffd080   equ $00ffd080
com31_record_scan_count_minus_one     equ $001f
com31_record_stride                   equ $0080
com31_record_selector_offset          equ $47
com31_record_selector_value           equ $03
com31_record_condition_offset         equ $44
com31_record_condition_value          equ $00
com31_record_longword_offset_a        equ $02
com31_record_longword_offset_b        equ $38
com31_record_resume_entry_00ffa516    equ $00ffa516

com31_record_pool_continuation_select:
        lea.l   (com31_record_pool_00ffd000).l,a1
        move.w  #com31_record_scan_count_minus_one,d0
.scan_record:
        cmpi.b  #com31_record_selector_value,com31_record_selector_offset(a1)
        bne.b   .next_record
        tst.b   com31_record_condition_offset(a1)
        beq.b   .selected
.next_record:
        adda.l  #com31_record_stride,a1
        dbra    d0,.scan_record
        lea.l   (com31_record_pool_fallback_00ffd080).l,a1
.selected:
        move.l  com31_record_longword_offset_a(a1),com31_record_longword_offset_b(a1)
        move.l  #com31_record_resume_entry_00ffa516,com31_record_longword_offset_a(a1)
        rts

com31_record_pool_continuation_select_end:
        ifne    com31_record_pool_continuation_select_end-$00ffa516
        fail    "COM_31 record-pool continuation select size/layout changed"
        endif
