; Use the linked record as the target of the facing calculation.
; Fall through to the matched facing calculation.
; The next instruction belongs to the separately matched routine.

        org     $00ff4f2e

face_linked_record:
        movea.l  $30(a0),a1
