; SRUN_M.PRG [4184,41D6), 82 bytes.
; Set up maintained mask-sequence callback 41D6, rooted at table 3414 slot 6.
; Initialize scroll FFC49C and record geometry/style, then select descriptor
; FFCE8E+C0 through preserved 5C1C and publish flags FFCEB0/FFC415. The
; maintained callback applies local masks at 4270 to output 204560 in fixed
; rows and submits the resulting resource; this concrete registered mask
; resource flow supports inferred game ownership. Callback, descriptor data
; and helpers preserved; supplier and runtime unknown. Signature repeats
; only within SRUN_M. This setup was not previously manifest-enrolled.
        org $FF4184
srun_m_mask_sequence_record_setup_4184:
        lea       ($ff41d6).l,a1
        bsr.w     $ff5232
        bcc.s     .at_4192
        rts       
.at_4192:
        move.w    #$140,($ffc49c).l
        move.w    #$80,$a(a1)
        move.w    #$d8,$e(a1)
        move.w    #$200,$8(a1)
        movea.l   ($ffce8e).l,a2
        adda.l    #$c0,a2
        move.b    #$1,d0
        move.b    #$4,d1
        bsr.w     $ff5c1c
        move.b    #$ff,($ffceb0).l
        move.b    #$ff,($ffc415).l
        rts       
        ifne *-$FF41D6
        fail "srun_m_mask_sequence_record_setup_4184 end mismatch"
        endif
