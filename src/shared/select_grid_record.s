; Shadowrun Sega CD -- validate and select the record at a grid cell
;
; COM_10.P [0x9E56,0x9ED8), 130 bytes, in 31 COM overlays.
; A0 supplies cell coordinates to the preserved helper at entry+$82, which
; returns A1 pointing to a grid word. Its low byte must be nonzero; its high
; byte is the record index and must be in 1..31. Records have $80-byte stride
; at $FFD000. Unless both mode words are 4, reject the current selector and
; require record byte +$47 >= 5 and bit 6 of record byte +$07 to be set.
; Success writes the index to $21ABE4, returns A2 as the record and clears
; carry. Failure sets carry. D0, D1, A1, A2 and condition codes can change.

        org     $00ff9e56

grid_mode               equ     $0021abec
selection_mode          equ     $0021aae4
current_record_selector equ     $0021abe2
selected_record_index   equ     $0021abe4
record_table            equ     $00ffd000

select_grid_record:
        bsr.w   select_grid_record+$82
        move.w  (a1),d0
        andi.w  #$00ff,d0
        beq.b   .reject
        move.w  (a1),d0
        lsr.w   #8,d0
        tst.w   d0
        beq.b   .reject
        cmpi.w  #$0020,d0
        bcc.b   .reject
        cmpi.w  #4,grid_mode.l
        bne.b   .check_current
        cmpi.w  #4,selection_mode.l
        beq.b   .locate_record
.check_current:
        andi.w  #$001f,d0
        cmp.w   current_record_selector.l,d0
        beq.b   .reject
.locate_record:
        move.w  d0,d1
        lsl.w   #7,d1
        andi.l  #$0000ffff,d1
        addi.l  #record_table,d1
        movea.l d1,a2
        cmpi.w  #4,grid_mode.l
        bne.b   .check_record
        cmpi.w  #4,selection_mode.l
        beq.b   .accept
.check_record:
        cmpi.b  #5,$47(a2)
        bcs.b   .reject
        btst    #6,$07(a2)
        beq.b   .reject
.accept:
        move.w  d0,selected_record_index.l
        andi.w  #$fffe,sr
        rts
.reject:
        ori.w   #1,sr
        rts

select_grid_record_end:
        ifne    select_grid_record_end-select_grid_record-$82
        fail    "grid record selection size changed"
        endif
