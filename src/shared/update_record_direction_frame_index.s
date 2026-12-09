; Update the direction-based frame index in the record at A0.
; COM_10.P [0x4FF4,0x5012); 30 bytes in 31 overlays.
; Multiply half of direction byte +$41 by stride byte +$32, then add
; base byte +$33 to the low byte. Store that byte at +$31 and +$09.
; D0, D1.w and condition codes change. Record and frame bounds are unproven.

        org     $00ff4ff4

update_record_direction_frame_index:
        clr.w   d0
        move.b  $41(a0),d0
        lsr.w   #1,d0
        clr.w   d1
        move.b  $32(a0),d1
        mulu.w  d1,d0
        add.b   $33(a0),d0
        move.b  d0,$31(a0)
        move.b  d0,$09(a0)
        rts

update_record_direction_frame_index_end:
        ifne    update_record_direction_frame_index_end-update_record_direction_frame_index-$1e
        fail    "record direction frame index size changed"
        endif
