; Shadowrun Sega CD -- SRUN_A.P script-selected record publication
;
; Canonical [0x5FCE,0x601A), runtime $00FF5FCE-$00FF601A.
; Entry 6 of the +0x4F82 pointer table, reached by the indexed script
; dispatchers at +0x1F8C/+0x1F9A. The preserved +0x314E helper receives
; the local block at +0x601A. Carry set returns without the updates.
;
; With carry clear, set two overlay bytes, preserve A0, copy A1 as left
; by the helper into A0 and write its +$28 word. Publish a word at
; $FFC658 and call preserved +0x607E, then restore A0 and update two
; more overlay fields. No gameplay meanings are assigned to these fields.
; The single-register MOVEM pair and explicit long operands are intentional
; encoding choices; a shorter MOVE.L save/restore would change the bytes.

        org     $00ff5fce

local_block             equ     $00ff601a
record_helper           equ     $00ff314e
field_helper            equ     $00ff607e
overlay_flag_c414       equ     $00ffc414
overlay_flag_c415       equ     $00ffc415
state_word_c658         equ     $00ffc658
state_byte_c3eb         equ     $00ffc3eb
state_word_c44a         equ     $00ffc44a

srun_a_record_publish_5fce:
        lea.l   local_block.l,a1
        bsr.w   record_helper
        bcc.b   .publish_record
        rts
.publish_record:
        move.b  #$ff,overlay_flag_c414.l
        move.b  #$ff,overlay_flag_c415.l
        movem.l a0,-(sp)
        movea.l a1,a0
        move.w  #$01bc,$0028(a0)
        move.w  #1,state_word_c658.l
        bsr.w   field_helper
        movem.l (sp)+,a0
        ori.b   #3,state_byte_c3eb.l
        move.w  #2,state_word_c44a.l
        rts

srun_a_record_publish_5fce_end:
        ifne    srun_a_record_publish_5fce_end-$00ff601a
        fail    "SRUN_A record publication size/layout changed"
        endif
