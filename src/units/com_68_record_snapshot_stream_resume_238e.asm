; COM_68.P [238E,23DC), stream-command table pointer at 16BA.
; Unless mode FFC448 is 3, retain low coordinate bytes and invoke
; preserved 244E to snapshot category-3 record payloads into FFC200.
; Resume the stream saved in FFBD04, reset FFC44A, set mode 1 and
; mark both local input bytes FF. The record snapshot/coordinate/stream
; protocol supports inferred game ownership; meanings/runtime unknown.
; All snapshot, dispatch and data bytes outside this unit preserved.
        org $FF238E
snapshot_and_resume_stream:
        cmpi.w #3,($FFC448).l
        beq.b .resume
        move.b ($21AB9F).l,($FFC014).l
        move.b ($21ABA1).l,($FFC015).l
        bsr.w $FF244E
.resume:
        move.l ($FFBD04).l,d0
        move.l d0,($FFC40C).l
        clr.w ($FFC44A).l
        move.w #1,($FFC448).l
        move.b #$FF,($FFC415).l
        move.b #$FF,($FFC414).l
        rts
        ifne *-$FF23DC
        fail "COM_68 snapshot resume end mismatch"
        endif
