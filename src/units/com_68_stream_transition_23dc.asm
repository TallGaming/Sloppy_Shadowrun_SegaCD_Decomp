; COM_68.P [23DC,244E), stream table 161E slot 114.
; Record the supplied word and transition stream state to mode 3. Depending on
; the previous mode, save the stream pointer or copy grid coordinates and call
; a preserved helper. Both paths invalidate the two pending byte fields.
; Grid/stream integration supports inferred game ownership; runtime unknown.
        org $FF23DC
transition_stream_mode:
        move.w d0,($FFBD12).l
        cmpi.w #1,($FFC448).l
        beq.s .save_stream
        move.b ($21AB9F).l,($FFC014).l
        move.b ($21ABA1).l,($FFC015).l
        bsr.w $FF244E
        clr.w ($FFC44A).l
        move.w #3,($FFC448).l
        move.b #$FF,($FFC415).l
        move.b #$FF,($FFC414).l
        rts
.save_stream:
        move.l ($FFC40C).l,d0
        move.l d0,($FFBD04).l
        move.w #3,($FFC448).l
        bsr.w $FF3D74
        move.b #$FF,($FFC415).l
        move.b #$FF,($FFC414).l
        rts
        ifne *-$FF244E
        fail "COM_68 stream transition end mismatch"
        endif
