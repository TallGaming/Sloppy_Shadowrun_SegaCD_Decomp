; Shadowrun Sega CD -- snapshot selected active record slots
;
; COM_10.P [0x23C0,0x2416); 86 bytes in 34 game files.
; Scan 32 records at $FFD000, stride $80. An active record has a nonzero
; word at +$00, byte +$47 equal to 3, and slot byte +$44 below 4. Copy
; 58 bytes from record +$40 to $FFC200 + slot*$40. The last six bytes of
; each destination slot are not written. Later records can replace a slot.
; D0, D4, D6, A1-A3 and condition codes change. D1-D3, D5, D7, A0 and
; A4-A6 are preserved. There are no external calls or direct VDP accesses.

        org     $00ff23c0

record_pool             equ     $00ffd000
record_snapshots        equ     $00ffc200

snapshot_record_slots:
        lea     record_pool.l,a1
        move.w  #$001f,d6
.next_record:
        tst.w   0(a1)
        beq.b   .advance_record
        cmpi.b  #3,$47(a1)
        bne.b   .advance_record
        cmpi.b  #4,$44(a1)
        bcc.b   .advance_record
        clr.w   d0
        move.b  $44(a1),d0
        mulu.w  #$0040,d0
        andi.l  #$0000ffff,d0
        lea     record_snapshots.l,a3
        adda.l  d0,a3
        movea.l a1,a2
        adda.l  #$00000040,a2
        move.w  #$0039,d4
.copy_byte:
        move.b  (a2)+,(a3)+
        dbra    d4,.copy_byte
.advance_record:
        adda.l  #$00000080,a1
        dbra    d6,.next_record
        rts

snapshot_record_slots_end:
        ifne    snapshot_record_slots_end-snapshot_record_slots-$56
        fail    "record snapshot size changed"
        endif
