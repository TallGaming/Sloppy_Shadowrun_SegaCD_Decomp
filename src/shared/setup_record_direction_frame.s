; Set a record frame from its direction to the selected record.
; COM_10.P [0x9F58,0x9F96), 62 bytes in 30 COM overlays.
; A0 points to the task record. A1 is loaded from $21ABDE and the helper
; at entry-$6016 derives a direction from the two records. A shifted
; direction and record bytes +$32/+$33 set frame bytes +$41/+$31/+$09.
; Save the old +$34 pointer at $21AC12, install the 12-byte frame sequence
; at $FF9462, set word +$22 to $0100, and tail-branch to entry-$605E.
; The sequence bytes match in all 30 overlays and remain outside this unit.
; D0, D1, A1 and condition codes can change; helper effects are unknown.

        org     $00ff9f58

selected_record_pointer equ     $0021abde
saved_frame_pointer     equ     $0021ac12
record_frame_sequence   equ     $00ff9462

setup_record_direction_frame:
        movea.l selected_record_pointer.l,a1
        bsr.w   setup_record_direction_frame-$6016
        lsr.w   #1,d0
        move.b  d0,$41(a0)
        clr.w   d1
        move.b  $32(a0),d1
        mulu.w  d1,d0
        add.b   $33(a0),d0
        move.b  d0,$31(a0)
        move.b  d0,$09(a0)
        move.l  $34(a0),saved_frame_pointer.l
        move.l  #record_frame_sequence,$34(a0)
        move.w  #$0100,$22(a0)
        bra.w   setup_record_direction_frame-$605e

setup_record_direction_frame_end:
        ifne    setup_record_direction_frame_end-setup_record_direction_frame-$3e
        fail    "record direction frame setup size changed"
        endif
