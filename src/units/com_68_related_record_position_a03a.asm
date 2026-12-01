; COM_68.P [0xA03A,0xA05C). A1 is a newly initialized related record.
; Return selected source record in A2. Derive output word +0x0A from
; source +0x0A plus eight; derive +0x0E from state 21ABA0 * 16 + 0x60.
; All arithmetic remains word-sized, including wraparound.
; Constructors 0x9FC6/0xA0A6 are selected by local word 21AAE4 through
; indexed table 0x9FAE; each stores its parent link before calling here.
; Source pointer 21ABDE is also supplied from captured context 21ABDA.
; Local state/related-record flow supports inferred game ownership;
; field/helper/supplier meanings and runtime remain unknown.
        org     $FFA03A
related_record_position:
        movea.l ($21ABDE).l,a2
        move.w  $0A(a2),d0
        addq.w  #8,d0
        move.w  d0,$0A(a1)
        move.w  ($21ABA0).l,d0
        lsl.w   #4,d0
        addi.w  #$60,d0
        move.w  d0,$0E(a1)
        rts
        ifne    *-$FFA05C
        fail    "COM_68 related-record position end mismatch"
        endif
