; Shadowrun (Sega CD, Compile, 1996) -- SRUN_S.PRG table initialization
;
; Canonical identity: SRUN_S.PRG [0x0314, 0x0386), LBA 82
; CPU/load mapping:    Sub-CPU 68000; Program-RAM base $000000 (headerless PRG)
; Runtime range:      $000314-$000386
; Entry evidence:      the matched SR-mode initializer at $000176 calls it.
;
; The routine raises SR to $2200, calls the low Program-RAM entry at $5D00C,
; installs a JMP opcode and the caller-supplied A1 at $5F82/$5F84, and sets
; bits 1 and 3 of the Sub-CPU gate-array byte $FF8033. It drops to SR $2000,
; calls $5D000 with A0=$60000, A2=$70000 and A3=$14106, then writes four
; 16-byte records to $14106. The BIOS entry, vector, gate-array and record
; meanings remain unverified; the DBRA count is the original pre-decrement.

        org     $000314

sub_entry_5d00c         equ     $0005d00c
sub_entry_5d000         equ     $0005d000
jump_slot               equ     $00005f82
jump_target             equ     $00005f84
sub_gate_8033           equ     $00ff8033
buffer_60000            equ     $00060000
buffer_70000            equ     $00070000
table_14106             equ     $00014106
jump_opcode             equ     $4ef9
record_predecrement     equ     3

sub_table_init:
        move.w  #$2200,sr
        jsr     (sub_entry_5d00c).l
        move.w  #jump_opcode,(jump_slot).w
        move.l  a1,(jump_target).w
        bset.b  #1,(sub_gate_8033).l
        bset.b  #3,(sub_gate_8033).l
        move.w  #$2000,sr
        lea.l   (buffer_60000).l,a0
        lea.l   (buffer_70000).l,a2
        lea.l   (table_14106).l,a3
        jsr     (sub_entry_5d000).l
        lea.l   (table_14106).l,a1
        move.w  #record_predecrement,d0
.fill_records:
        move.l  #$2defa,(a1)+
        move.b  #$ff,(a1)+
        move.b  #$ff,(a1)+
        move.w  #$05a3,(a1)+
        move.w  #$0180,(a1)+
        move.w  #$01cc,(a1)+
        move.w  #$0000,(a1)+
        move.w  #$0000,(a1)+
        dbra    d0,.fill_records
        rts

sub_table_init_end:
        ifne    sub_table_init_end-$000386
        fail    "SRUN_S table initialization size/layout changed"
        endif
