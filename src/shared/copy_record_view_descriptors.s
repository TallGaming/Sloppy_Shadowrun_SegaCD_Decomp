; Copy the current pair of record view descriptors.
; COM_10.P [0x9BD2,0x9BEE); 28 bytes in 30 overlays.
; Copy the longwords at $21AC24/$21AC28 to $21AC2C/$21AC30, then
; pass $8901 in D0.W to the existing display helper. Helper effects and
; descriptor bounds are not established.

        org     $00ff9bd2

view_horizontal         equ     $0021ac24
view_vertical           equ     $0021ac28
saved_view_horizontal   equ     $0021ac2c
saved_view_vertical     equ     $0021ac30

copy_record_view_descriptors:
        move.l  view_horizontal.l,saved_view_horizontal.l
        move.l  view_vertical.l,saved_view_vertical.l
        move.w  #$8901,d0
        bra.w   copy_record_view_descriptors-$6c3e

copy_record_view_descriptors_end:
        ifne    copy_record_view_descriptors_end-copy_record_view_descriptors-$1c
        fail    "record view descriptor size changed"
        endif
