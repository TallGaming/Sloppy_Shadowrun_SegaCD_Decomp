; Shadowrun Sega CD -- SRUN_X.P script transfer service at +0x1E50
;
; Canonical [0x1E50,0x1EFA), 170 bytes / 33 M68000 instructions.
; Main-CPU overlay base $FF0000. Entry 53 in the script-command table at
; +0x16C2 is the pointer at +0x1796. The verified +0x16A0 consumer reads
; command/argument words, advances $FFC40C and JSRs through this table.
;
; Stage the masked argument plus $42000 and fixed transfer fields, consume
; one additional script word, and signal bit 3 at $FFC352. Three preserved
; helper calls precede a three-word header read at $204400. A stacked D2
; value supplies D0 for +0x277E; preserve the original first header read even
; though D0 is restored afterwards. D1/A1 are saved around that call so the
; original D1 word can advance A1 for the following +0x2F2E call.
;
; Store $FFCF68 at $FFCF78, which adjacent maintained command +0x1EFA uses.
; Tail-branch to preserved +0x2A4E with D0's low word set to $8300. This
; local command/descriptor/header/continuation path supports inferred game-
; specific ownership. Field/header/address-domain/helper/event meanings and
; runtime remain unknown. All helpers, tables and payload data are preserved.
; The word write into D2 leaves its upper word intact before the full MOVEM;
; retain the original widths, register masks and ordering for exact encoding.
; Bytes and complete aligned signature each occur once across 46 verified
; executable-bearing files.

        org     $00ff1e50

local_word_ceb8         equ     $00ffceb8
script_cursor           equ     $00ffc40c
transfer_pointer_36e    equ     $00ffc36e
local_word_ceb4         equ     $00ffceb4
transfer_pointer_372    equ     $00ffc372
transfer_word_376       equ     $00ffc376
transfer_request_352    equ     $00ffc352
transfer_status_422     equ     $00ffc422
existing_helper_0302   equ     $00ff0302
existing_helper_2a36   equ     $00ff2a36
existing_helper_0182   equ     $00ff0182
existing_header        equ     $00204400
local_word_ceb6         equ     $00ffceb6
script_status_byte     equ     $00ffc415
existing_transfer_277e equ     $00ff277e
saved_pointer_cf68     equ     $00ffcf68
service_pointer_cf78   equ     $00ffcf78
existing_dispatch_2f2e equ     $00ff2f2e
existing_tail_2a4e     equ     $00ff2a4e

srun_x_script_transfer_service_1e50:
        move.w  #$a200,local_word_ceb8.l
        move.w  #$4000,d2
        movem.l d2,-(sp)
        movea.l script_cursor.l,a0
        andi.l  #$0000ffff,d0
        addi.l  #$00042000,d0
        move.l  d0,transfer_pointer_36e.l
        move.w  (a0)+,local_word_ceb4.l
        move.l  a0,script_cursor.l
        move.l  #$00084400,transfer_pointer_372.l
        move.w  #$13ff,transfer_word_376.l
        bset.b  #3,transfer_request_352.l
        move.w  #$ffff,transfer_status_422.l
        bsr.w   existing_helper_0302
        bsr.w   existing_helper_2a36
        bsr.w   existing_helper_0182

        lea.l   existing_header.l,a1
        move.w  (a1)+,d0
        move.w  (a1)+,d1
        move.w  (a1)+,local_word_ceb6.l
        movem.l (sp)+,d0
        move.b  #$ff,script_status_byte.l
        movem.l d1/a1,-(sp)
        lsr.w   #1,d1
        bsr.w   existing_transfer_277e
        movem.l (sp)+,d1/a1

        move.l  saved_pointer_cf68.l,service_pointer_cf78.l
        adda.w  d1,a1
        movea.l a1,a2
        move.b  #1,d0
        bsr.w   existing_dispatch_2f2e
        move.w  #$8300,d0
        bra.w   existing_tail_2a4e

srun_x_script_transfer_service_1e50_end:
        ifne    srun_x_script_transfer_service_1e50_end-$00ff1efa
        fail    "SRUN_X script transfer service size/layout changed"
        endif
