; Shadowrun Sega CD -- COM_50.P paired record-marker insertion at +0xA54E
;
; Canonical [0xA54E,0xA580), 50 bytes / 16 M68000 instructions.
; Main-CPU overlay base $FF0000. Pointer +0xA4FA is entry 17 of eighteen
; in [0xA4B6,0xA4FE). Verified +0x1BF8/+0x1C06 dispatch through this
; table using A2; the second path also consumes a longword script operand.
;
; Starting at $FFC0E4, scan at most nineteen four-byte entries for a zero
; first byte. If found, write $110000FF, advance one entry and continue
; searching for another zero first byte, then write $130000FF.
; Preserve the original reuse of D6: it is neither reset nor decremented
; between stages. Consequently the second search can inspect one entry
; beyond the first search's maximum range. Actual list capacity is unknown.
;
; The local script-table activation and specialized paired RAM writes support
; inferred game-specific ownership. Marker/record/consumer meanings and runtime
; remain unknown. Preserve the input table and all neighboring code/data.

        org     $00ffa54e

local_record_list      equ     $00ffc0e4
first_scan_count       equ     18
first_marker           equ     $110000ff
second_marker          equ     $130000ff

com_50_paired_record_marker_insert_a54e:
        lea.l   local_record_list.l,a1
        move.w  #first_scan_count,d6
.find_first:
        tst.b   (a1)
        beq.b   .insert_first
        addq.l  #4,a1
        dbra    d6,.find_first
        rts
.insert_first:
        move.l  #first_marker,(a1)
        addq.l  #4,a1
.find_second:
        tst.b   (a1)
        beq.b   .insert_second
        addq.l  #4,a1
        dbra    d6,.find_second
        rts
.insert_second:
        move.l  #second_marker,(a1)
        rts

com_50_paired_record_marker_insert_a54e_end:
        ifne    com_50_paired_record_marker_insert_a54e_end-$00ffa580
        fail    "COM_50 paired record marker insertion size/layout changed"
        endif
