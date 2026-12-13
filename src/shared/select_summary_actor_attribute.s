; Read the alternate actor attribute for the record summary.
; A1 points to the actor. The tail reader returns the normalized word in D1.
; Field +$60 (COM_68 uses +$5E). The caller retains its original return address.
        org     $00ffa76e

read_actor_attribute    equ     $00ffa698

select_summary_actor_attribute:
        bra.w   read_actor_attribute
