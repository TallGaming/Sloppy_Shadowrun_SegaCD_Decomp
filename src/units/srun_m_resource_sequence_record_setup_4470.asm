; SRUN_M.PRG [4470,44C2), 82 bytes.
; Rooted at table 3414 slot 7, register maintained sequence callback 44C2.
; Initialize negative scroll offset FFC49C, record geometry/style and
; descriptor FFCE8E+120; publish FFCEB0/FFC415 flags. Maintained 44C2
; implements the local multi-stage resource/record sequence with concrete
; descriptor and continuation paths, linking this initializer to its game
; resource lifecycle. This supports inferred game ownership. Descriptor
; data, callback and all helpers preserved; supplier/runtime unknown.
; Signature recurrence is only within SRUN_M.
        org $FF4470
srun_m_resource_sequence_record_setup_4470:
        lea       ($ff44c2).l,a1
        bsr.w     $ff5232
        bcc.s     .at_447e
        rts       
.at_447e:
        move.w    #$fec0,($ffc49c).l
        move.w    #$80,$a(a1)
        move.w    #$b0,$e(a1)
        move.w    #$201,$8(a1)
        movea.l   ($ffce8e).l,a2
        adda.l    #$120,a2
        move.b    #$1,d0
        move.b    #$4,d1
        bsr.w     $ff5c1c
        move.b    #$ff,($ffceb0).l
        move.b    #$ff,($ffc415).l
        rts       
        ifne *-$FF44C2
        fail "srun_m_resource_sequence_record_setup_4470 end mismatch"
        endif
