; Calculate the scene window and resume the saved record task.
; A0 is the task record; A1 supplies the two window position bytes.
; Save the BSR return PC, clamp the two offsets against the local
; bounds, and call two existing helpers. If no update is pending,
; publish A0+$38 at A0+$02 and jump to that saved PC. The final
; indirect target depends on the task; helper effects remain unproven.

        org     $00ff4f74

window_width           equ     $0021aba2
window_height          equ     $0021aba4
window_left            equ     $0021abae
window_top             equ     $0021abb0
scene_update_pending   equ     $0021abac
existing_scene_setup   equ     $00ff4ff0
existing_scene_service equ     $00ff3f1e

com_68_update_scene_window_and_resume_4f74:
        movem.l (a7)+,d1
        move.l  d1,$38(a0)
        clr.w   d0
        move.b  $41(a1),d0
        clr.w   window_left.l
        cmpi.w  #$0a,d0
        bls.b   .begin_y
        move.w  d0,d1
        subi.w  #$0a,d1
        move.w  window_width.l,d2
        subi.w  #$0a,d2
        cmp.w   d1,d2
        bcc.b   .store_x
        move.w  d2,d1
.store_x:
        move.w  d1,window_left.l
.begin_y:
        clr.w   d0
        move.b  $42(a1),d0
        clr.w   window_top.l
        cmpi.w  #$07,d0
        bls.b   .update
        move.w  d0,d1
        subq.w  #7,d1
        move.w  window_height.l,d2
        subq.w  #7,d2
        cmp.w   d1,d2
        bcc.b   .store_y
        move.w  d2,d1
.store_y:
        move.w  d1,window_top.l
.update:
        bsr.w   existing_scene_setup
        bsr.w   existing_scene_service
        tst.w   scene_update_pending.l
        beq.b   .resume
        rts
.resume:
        movea.l $38(a0),a2
        move.l  a2,$02(a0)
        jmp     (a2)

com_68_update_scene_window_and_resume_4f74_end:
        ifne    com_68_update_scene_window_and_resume_4f74_end-com_68_update_scene_window_and_resume_4f74-$7c
        fail    "scene window continuation size changed"
        endif
