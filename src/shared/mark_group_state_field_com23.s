; Mark the selected state field and clear its visit bit for the next group entry.
; COM_23.P +$22A2

        org     $00ff22a2

group_states            equ     $ffb3a4
state_flags             equ     $ffb294
mark_field              equ     $ff22dc
visits                  equ     $ffb29c

mark_group_state_field_com23:
        lea     group_states.l,a1
        lea     state_flags.l,a2
        bsr.w   mark_field
        move.w  visits.l,d1
        bclr    d0,d1
        move.w  d1,visits.l
        rts
