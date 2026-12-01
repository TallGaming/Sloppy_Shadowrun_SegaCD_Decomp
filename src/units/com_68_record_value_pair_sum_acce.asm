; COM_68.P [0xACCE,0xACFA), eleven instructions through RTS.
; A1 is a selected record. Read its byte at (word 21AAE4 + 0x67),
; and byte +0x73. Publish both as words and their word-sized sum.
; Keep signed word index addressing and partial D0/D1 register writes.
; Direct caller 4BF4 belongs to mode-dispatched entry 4A92 and supplies
; captured record 21ABDA; dispatcher 5C26 also reaches here for mode 4.
; Record +0x73 participates in the editable-state transaction at 6FD2/70C8.
; These local record/state dependencies support inferred game ownership;
; value/helper/supplier meanings and runtime remain unknown.
        org     $FFACCE
record_value_pair_sum:
        move.w  ($21AAE4).l,d1
        addi.w  #$67,d1
        clr.w   d0
        move.b  (a1,d1.w),d0
        clr.w   d1
        move.b  $73(a1),d1
        move.w  d0,($21ABFC).l
        move.w  d1,($21ABFE).l
        add.w   d1,d0
        move.w  d0,($21ABFA).l
        rts
        ifne    *-$FFACFA
        fail    "COM_68 record-value sum end mismatch"
        endif
