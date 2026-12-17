; Stage the two scene resources and run the linked page sequence.
; The script task at +$AA0E supplies A0 and the linked page record.

        org     $00ffaa68

yield_record               equ     $00ff3250
scene_header               equ     $00204400
transfer_frame             equ     $00ff3536
scene_record               equ     $00ffce86
copy_display_slot          equ     $00ff47bc
queue_command              equ     $00ff42dc
update_scene_state         equ     $00ffac7e
scene_flags                equ     $00ffc3e0
resource_id                equ     $00ffc354
resource_target            equ     $00ffc358
resource_count             equ     $00ffc356
request_flags              equ     $00ffc352
sub_status                 equ     $00a1200f
copy_source                equ     $00ffc36e
copy_destination           equ     $00ffc372
copy_limit                 equ     $00ffc376
stage_mode                 equ     $00ffc392
stage_source               equ     $00ffc394
stage_destination          equ     $00ffc398
stage_flags                equ     $00ffc353
second_block               equ     $00204d00
page_slot_data             equ     $00ffaec0
set_scene_byte             equ     $00ff4d52
start_page_task            equ     $00ffad04
page_list                  equ     $00ffaf40
play_page_sequence         equ     $00ffadbe
set_record_timer           equ     $00ff3238
script_wait                equ     $00ffc414
page_signal                equ     $00ffce36
reset_scene_state          equ     $00ff4d90
scene_latch                equ     $00ffcfac
finish_record              equ     $00ff320e

play_linked_scene_pages:
        bsr.w    yield_record
        ; The header supplies the byte offset to the linked scene data.
        lea.l    scene_header.l,a1
        move.w   (a1)+,d0
        move.w   (a1)+,d1
        move.w   (a1)+,d0
        movem.l  d1/a1,-(a7)
        move.w   #$6800,d0
        move.w   #$400,d1
        bsr.w    transfer_frame
        movem.l  (a7)+,d1/a1
        adda.w   d1,a1
        ; Publish the data pointer through the scene record before loading slot zero.
        movea.l  scene_record.l,a2
        movea.l  $18(a2),a2
        move.l   a1,(a2)
        adda.l   #$8c0,a1
        movea.l  a1,a2
        move.b   #$0,d0
        bsr.w    copy_display_slot
        bsr.w    yield_record
        move.w   #$6,d0
        bsr.w    queue_command
        bsr.w    yield_record
        bsr.w    update_scene_state
        ; Save the first resource request and poll the Sub CPU after yielding.
        andi.b   #$ef,scene_flags.l
        move.w   #$16f,resource_id.l
        move.l   #$42000,resource_target.l
        move.w   #$1,resource_count.l
        bset     #$0,request_flags.l
        bsr.w    yield_record
        btst     #$0,sub_status.l
        beq.b    stage_first_page
        rts

stage_first_page:
        move.l   #$42000,copy_source.l
        move.l   #$84400,copy_destination.l
        move.w   #$fff,copy_limit.l
        bset     #$3,request_flags.l
        bsr.w    yield_record
        lea.l    scene_header.l,a1
        move.w   #$20,d0
        move.w   #$800,d1
        bsr.w    transfer_frame
        bsr.w    yield_record
        ; Request the second resource in the same staging area.
        move.w   #$11d,resource_id.l
        move.l   #$42000,resource_target.l
        move.w   #$1,resource_count.l
        bset     #$0,request_flags.l
        bsr.w    yield_record
        btst     #$0,sub_status.l
        beq.b    stage_second_page
        rts

stage_second_page:
        move.w   #$0,stage_mode.l
        move.l   #$42000,stage_source.l
        move.l   #$84400,stage_destination.l
        bset     #$1,stage_flags.l
        bsr.w    yield_record
        ; Copy the two adjacent blocks into successive display regions.
        lea.l    scene_header.l,a1
        move.w   #$2020,d0
        move.w   #$480,d1
        bsr.w    transfer_frame
        bsr.w    yield_record
        lea.l    second_block.l,a1
        move.w   #$2920,d0
        move.w   #$480,d1
        bsr.w    transfer_frame
        bsr.w    yield_record
        ; Wait for the linked record to clear its signal word.
        move.w   #$ffff,$2c(a0)
        bsr.w    yield_record
        tst.w    $2c(a0)
        beq.b    start_linked_pages
        rts

start_linked_pages:
        move.w   #$7,d0
        bsr.w    queue_command
        lea.l    page_slot_data.l,a2
        move.b   #$1,d0
        bsr.w    copy_display_slot
        bsr.w    yield_record
        move.b   #$15,d0
        bsr.w    set_scene_byte
        bsr.w    start_page_task
        bsr.w    yield_record
        ; Run the linked pages and allow the script to continue after the delay.
        lea.l    page_list.l,a1
        bsr.w    play_page_sequence
        move.w   #$10,d0
        bsr.w    set_record_timer
        bsr.w    yield_record
        clr.b    script_wait.l
        bsr.w    yield_record
        tst.w    page_signal.l
        beq.b    resume_scene
        rts

resume_scene:
        ; Reassert the wait byte during the closing transition.
        move.b   #$ff,script_wait.l
        jsr      reset_scene_state.l
        bsr.w    yield_record
        bsr.w    yield_record
        bsr.w    update_scene_state
        move.w   #$1e,d0
        bsr.w    set_record_timer
        bsr.w    yield_record
        move.w   #$ffff,$2c(a0)
        bsr.w    yield_record
        tst.w    $2c(a0)
        beq.b    finish_scene
        rts

finish_scene:
        move.w   #$0,d0
        bsr.w    queue_command
        bsr.w    yield_record
        clr.b    script_wait.l
        clr.w    scene_latch.l
        ori.b    #$10,scene_flags.l
        bra.w    finish_record
