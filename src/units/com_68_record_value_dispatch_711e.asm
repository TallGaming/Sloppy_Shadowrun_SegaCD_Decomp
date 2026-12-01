; COM_68.P [0x711E,0x7146), eleven instructions through RTS.
; Load the selected record, perform the common value presentation, and
; select additional groups from unsigned byte +0x40. Value 2 calls 717C;
; value 3 calls 718C; values below 2 or at least 4 return after 7146.
; Local transaction at 6FD2 copies record +6F..+75 to FFCF88..FFCF8E;
; input paths edit that state and 70C8 writes it back. This supports
; inferred game ownership, not precise field/helper/supplier meanings.
; Runtime remains unknown. Presentation helpers and data are preserved.
        org     $FF711E
record_value_dispatch:
        movea.l ($21ABD4).l,a1
        bsr.w   $FF7146
        cmpi.b  #2,$40(a1)
        bcs.b   .return
        beq.b   .group_two
        cmpi.b  #4,$40(a1)
        bcc.b   .return
        bsr.w   $FF718C
        bra.b   .return
.group_two:
        bsr.w   $FF717C
.return:
        rts
        ifne    *-$FF7146
        fail    "COM_68 record-value dispatch end mismatch"
        endif
