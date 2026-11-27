; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X.P session initialization
;
; Canonical identity: SRUN_X.P [0x01D8, 0x0292), LBA 4672
; Runtime range:      $00FF01D8-$00FF0292 (overlay load base $00FF0000)
; Entry evidence:      the startup path calls it at $00FF003C.
;
; The routine clears three state fields, calls the shared Word-RAM clear at
; $FF01C4, then programs the same Word-RAM window twice from the word table
; at $FF0292 using the selector at $FFBD12. It copies eight longwords from
; $00200200 to $FFCE82, updates the script cursor at $FFC40C, clears two
; bytes, calls $FF22EE and the next session entry at $FF0298, and finally
; adjusts two status bytes at $FFC3E0/$FFC3E1. The selector, table, window
; registers and status meanings remain unverified.

        org     $00ff01d8

shared_wordram_clear    equ     $00ff01c4
wordram_state_a         equ     $00ffc49c
wordram_state_b         equ     $00ffc44c
wordram_flag            equ     $00ffcfd0
selector_bd12           equ     $00ffbd12
word_table_0292         equ     $00ff0292
wordram_control_200000  equ     $00200000
wordram_window_200002   equ     $00200002
wordram_window_200006   equ     $00200006
source_200200           equ     $00200200
mirror_ce82             equ     $00ffce82
script_cursor_c40c      equ     $00ffc40c
script_byte_c416        equ     $00ffc416
script_byte_c414        equ     $00ffc414
sub_entry_ff22ee        equ     $00ff22ee
sub_entry_ff321c        equ     $00ff321c
sub_entry_ff322a        equ     $00ff322a
next_session_entry      equ     $00ff0298
status_c3e0             equ     $00ffc3e0
status_c3e1             equ     $00ffc3e1
window_command          equ     $000c0200
copy_predecrement       equ     7

session_init:
        clr.l   (wordram_state_a).l
        clr.l   (wordram_state_b).l
        clr.w   (wordram_flag).l
        bsr.b   shared_wordram_clear

        move.w  (selector_bd12).l,d0
        lsl.w   #1,d0
        lea.l   (word_table_0292).l,a1
        move.w  (a1,d0.w),(wordram_window_200002).l
        move.l  #window_command,(wordram_window_200006).l
        bset.b  #0,(wordram_control_200000).l
        bsr.w   sub_entry_ff321c
        bsr.w   sub_entry_ff322a

        move.w  (selector_bd12).l,d0
        lsl.w   #1,d0
        lea.l   (word_table_0292).l,a1
        move.w  (a1,d0.w),(wordram_window_200002).l
        move.l  #window_command,(wordram_window_200006).l
        bset.b  #0,(wordram_control_200000).l
        bsr.w   sub_entry_ff321c
        bsr.w   sub_entry_ff322a

        lea.l   (source_200200).l,a1
        lea.l   (mirror_ce82).l,a2
        move.w  #copy_predecrement,d0
.copy_longwords:
        move.l  (a1)+,(a2)+
        dbra    d0,.copy_longwords
        move.l  (mirror_ce82).l,(script_cursor_c40c).l
        clr.b   (script_byte_c416).l
        clr.b   (script_byte_c414).l
        bsr.w   sub_entry_ff22ee
        bsr.w   next_session_entry
        andi.b  #$ef,(status_c3e0).l
        ori.b   #$40,(status_c3e1).l
        rts

session_init_end:
        ifne    session_init_end-$00ff0292
        fail    "SRUN_X session initialization size/layout changed"
        endif
