; Derive record frame fields from a selected record's direction.
; COM_10.P [0x9560,0x959E), 62 bytes in 31 overlays.
; A0 is the task record. A mode byte selects the record pointer at
; $21ABDA or $21ABDE for A1. The direction helper at entry-$561E uses
; the two records and returns D0.W. The routine shifts this value to set
; A0+$41, combines the next shift with A0+$32/+$33, and stores the low
; byte at A0+$31 and +$09. It copies A0+$34 to $21AC12. D0, D1, A1 and
; condition codes change; the helper can change additional registers.
; Record pointers and frame-table bounds are not proven.

        org     $00ff9560

first_record_pointer    equ     $0021abda
second_record_pointer   equ     $0021abde
selected_record_mode    equ     $0021ac17
selected_frame_pointer  equ     $0021ac12

derive_selected_record_frame:
        movea.l first_record_pointer.l,a1
        tst.b   selected_record_mode.l
        bne.b   .record_selected
        movea.l second_record_pointer.l,a1
.record_selected:
        bsr.w   derive_selected_record_frame-$561e
        lsr.w   #1,d0
        move.b  d0,$41(a0)
        lsr.w   #1,d0
        clr.w   d1
        move.b  $32(a0),d1
        mulu.w  d1,d0
        add.b   $33(a0),d0
        move.b  d0,$31(a0)
        move.b  d0,$09(a0)
        move.l  $34(a0),selected_frame_pointer.l
        rts

derive_selected_record_frame_end:
        ifne    derive_selected_record_frame_end-derive_selected_record_frame-$3e
        fail    "selected record frame size changed"
        endif
