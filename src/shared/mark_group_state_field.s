; Mark the selected state field and clear its visit bit for the next group entry.
; COM_10.P +$1DC0

        org     $00ff1dc0

group_states            equ     $ffbea6
state_flags             equ     $ffbd96
mark_field              equ     $ff1e28
visits                  equ     $ffbd9e

mark_group_state_field:
        lea     group_states.l,a1
        lea     state_flags.l,a2
        bsr.w   mark_field
        move.w  visits.l,d1
        bclr    d0,d1
        move.w  d1,visits.l
        rts
