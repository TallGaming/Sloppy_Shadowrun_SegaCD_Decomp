; Find a record whose value equals the current comparison value.
; COM_10.P [0x4464,0x44A0), 60 bytes in 32 COM overlays.
; Scan 32 records of $80 bytes at $FFD000. A candidate must have bit 6
; set and bit 5 clear in byte +$07, and byte +$7B equal to $FFCE38.
; Carry clear returns A1 pointing to the first match; carry set means no
; match. D0, D7, A1 and condition codes change. The producer at entry-$70
; computes the comparison byte from the eligible record values.

        org     $00ff4464

record_pool             equ     $00ffd000
record_comparison_value equ     $00ffce38

find_record_with_value:
        lea     record_pool.l,a1
        move.w  #$001f,d7
.scan_record:
        btst    #6,$07(a1)
        beq.b   .next_record
        btst    #5,$07(a1)
        bne.b   .next_record
        move.b  $7b(a1),d0
        cmp.b   record_comparison_value.l,d0
        beq.b   .found
.next_record:
        adda.l  #$0080,a1
        dbra    d7,.scan_record
        ori.w   #1,sr
        rts
.found:
        andi.w  #$fffe,sr
        rts

find_record_with_value_end:
        ifne    find_record_with_value_end-find_record_with_value-$3c
        fail    "record value search size changed"
        endif
