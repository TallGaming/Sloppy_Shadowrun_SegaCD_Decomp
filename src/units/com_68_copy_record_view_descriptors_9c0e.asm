; Shadowrun Sega CD -- copy selected-record view descriptors.
;
; Reference COM_68.P [0x9C0E,0x9C2A), 28 bytes; 1 exact game occurrence(s).
; All occurrences have mapped direct callers. The maintained game-record
; layout and named data match the existing copy_record_view_descriptors path.
; Record, resource and buffer bounds and runtime behavior remain unproven.

        org     $00ff9c0e

view_horizontal         equ     $0021ac24
view_vertical           equ     $0021ac28
saved_view_horizontal   equ     $0021ac2c
saved_view_vertical     equ     $0021ac30

com_68_copy_record_view_descriptors_9c0e:
        move.l  view_horizontal.l,saved_view_horizontal.l
        move.l  view_vertical.l,saved_view_vertical.l
        move.w  #$8901,d0
        bra.w   com_68_copy_record_view_descriptors_9c0e-$6a26

com_68_copy_record_view_descriptors_9c0e_end:
        ifne    com_68_copy_record_view_descriptors_9c0e_end-com_68_copy_record_view_descriptors_9c0e-$1c
        fail    "record view descriptor size changed"
        endif
