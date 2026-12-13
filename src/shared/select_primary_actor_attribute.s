; Use the primary actor attribute for the selected action.
; A1 points to the actor. The tail reader returns the normalized word in D1.
; Field +$5F (COM_68 uses +$60). The caller retains its original return address.
        org     $00ffa766

read_actor_attribute    equ     $00ffa6ac

select_primary_actor_attribute:
        bra.w   read_actor_attribute
