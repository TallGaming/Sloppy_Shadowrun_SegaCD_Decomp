; Shadowrun (Sega CD, Compile, 1996) -- SRUN_X script queue record setup
;
; Canonical identity: SRUN_X.P [0x378C, 0x37D0), LBA 4672
; CPU/load mapping:    Main-CPU 68000; overlay runtime base $FF0000
; Runtime range:      $FF378C-$FF37D0
; Entry evidence:     direct BSR.W caller at +0x3776 in the callback-stream
;                     handler at +0x376C.
;
; The routine submits local callback code at +0x37DA to queue manager +0x2396.
; On success it stores A0 and A2 as queue context, copies two words and one
; longword from the script data pointed to by A2, then sets additional queue
; fields and a continuation address at +0x37D0. Queue field meanings remain
; unknown; the runtime effect was not observed.

        org     $00ff378c

script_queue_callback_00ff37da equ $00ff37da
script_queue_reserve_00ff2396  equ $00ff2396
script_queue_status_value      equ $ff
script_queue_kind              equ 4
script_queue_mode              equ $80
script_queue_wait_count        equ $100
script_queue_continuation_00ff37d0 equ $00ff37d0

srun_x_script_queue_record_setup:
        lea.l   (script_queue_callback_00ff37da).l,a1
        bsr.w   script_queue_reserve_00ff2396
        bcc.b   .queue_ready
        rts
.queue_ready:
        move.l  a0,$30(a1)
        move.b  #script_queue_status_value,$2d(a0)
        move.l  a2,$3c(a1)
        move.w  (a2)+,$a(a1)
        move.w  (a2)+,$e(a1)
        move.l  (a2),$26(a1)
        move.w  #script_queue_kind,$8(a1)
        move.b  #script_queue_mode,$6(a1)
        move.l  #script_queue_continuation_00ff37d0,$34(a1)
        move.w  #script_queue_wait_count,$22(a1)
        rts

srun_x_script_queue_record_setup_end:
        ifne    srun_x_script_queue_record_setup_end-$00ff37d0
        fail    "SRUN_X script queue record setup size/layout changed"
        endif
