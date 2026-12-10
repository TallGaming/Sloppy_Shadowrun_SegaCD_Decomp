; Prepare an option list from the record display buffer.
; COM_10.P [0x537A,0x53BC); 66 bytes in 32 game images.
; Set display coordinates and pass the local byte buffer and option
; output buffer to the shared scan entry. The scan and frame transfer
; are separate routines. Buffer bounds remain unproven.

        org     $00ff537a

display_column                 equ     $00ffc35c
display_row                    equ     $00ffc35e
saved_column                   equ     $00ffcd8e
saved_row                      equ     $00ffcd90
display_buffer                 equ     $00204400
record_option_input            equ     $00ffc1f0
option_buffer                  equ     $00ffcdea
scan_record_options            equ     $00ff52f2

build_buffered_record_option_list:
        ; Set up the input and display buffers for the shared scanner.
        move.w    display_column.l,saved_column.l
        move.w    display_row.l,saved_row.l
        lea.l     display_buffer.l,a1
        move.w    #$9800,d0
        move.w    saved_column.l,d1
        lsl.w     #$6,d1
        move.w    d1,d6
        lsl.w     #$1,d6
        lea.l     record_option_input.l,a2
        lea.l     option_buffer.l,a3
        move.w    saved_row.l,d4
        subq.w    #$1,d4
        bra.w     scan_record_options

build_buffered_record_option_list_end:
        ifne    build_buffered_record_option_list_end-build_buffered_record_option_list-$42
        fail    "build_buffered_record_option_list size changed"
        endif
