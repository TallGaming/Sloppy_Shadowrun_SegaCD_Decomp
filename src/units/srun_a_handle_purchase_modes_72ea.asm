; Script slot $17 checks the price and actor slots before updating a count or an item.
; SRUN_A.P +$72EA

        org     $00ff72ea

actor_index             equ     $ffc042
actor_pool              equ     $ffc200
actor_slots             equ     $ffc21c
counts                  equ     $ffc1f0
count_table             equ     $21ab9a
slot_table              equ     $21ab8e
slot_limit              equ     $ffc060
count_limit             equ     $ffc062
count_price             equ     $21ab00
slot_price              equ     $21ab3c
item_id                 equ     $21ab3e
allowed_actors          equ     $21ab42
slot_number             equ     $21ab43
selection               equ     $ffcff4
result                  equ     $ffced4
stop_script             equ     $ffc415
wait_task               equ     $ffc414
first_task              equ     $ff7342
actor_task              equ     $ff74d8
slot_task               equ     $ff763c
start_task              equ     $ff314e
build_list              equ     $ff7826
read_count_entry        equ     $ffb95a
read_slot_entry         equ     $ffb912
check_balance           equ     $ff7d98
adjust_balance          equ     $ff7db4
refresh_balance         equ     $ff7dc2

srun_a_handle_purchase_modes_72ea:
; Modes 1 through 7 share the script result. Other values open the first task.
        cmpi.w  #1,d0
        beq.w   .check_actor
        cmpi.w  #2,d0
        beq.w   .list_counts
        cmpi.w  #3,d0
        beq.w   .buy_count
        cmpi.w  #4,d0
        beq.w   .open_slots
        cmpi.w  #5,d0
        beq.w   .list_slots
        cmpi.w  #6,d0
        beq.w   .check_slot
        cmpi.w  #7,d0
        beq.w   .replace
        lea     first_task.l,a1
        bsr.w   start_task
        bcc.b   .pause
        rts
.pause:
        move.b  #$ff,stop_script.l
        move.b  #$ff,wait_task.l
        rts

; The task callbacks in the gaps remain independent units.
        ds.b    330
.check_actor:
        move.w  actor_index.l,d0
        lsl.w   #6,d0
        andi.l  #$ffff,d0
        addi.l  #actor_pool,d0
        movea.l d0,a2
        cmpi.b  #10,$39(a2)
        bne.b   .open_actor
        move.w  #$ffff,result.l
        rts
.open_actor:
        lea     actor_task.l,a1
        bsr.w   start_task
        bcc.b   .bind
        rts
.bind:
; These two loads read address $00FF. They do not use immediate data.
        move.b  $ff.w,stop_script.l
        move.b  $ff.w,wait_task.l
        move.l  a2,$3c(a1)
        rts

        ds.b    208
.list_counts:
        movea.l count_table.l,a2
        clr.l   d2
        move.w  count_limit.l,d2
        move.w  #20,d3
        move.w  #1,d4
        bra.w   build_list

.buy_count:
        move.w  selection.l,d0
        bsr.w   read_count_entry
        move.w  count_price.l,d0
        bsr.w   check_balance
        bcc.b   .increment
        move.w  #1,result.l
        rts
.increment:
        lea     counts.l,a1
        move.w  selection.l,d0
        addq.w  #1,d0
        move.b  (a1,d0.w),d1
        addq.b  #1,d1
        bne.b   .commit_count
        move.w  #2,result.l
        rts
.commit_count:
        move.b  d1,(a1,d0.w)
        move.w  count_price.l,d0
        bsr.w   adjust_balance
        bsr.w   refresh_balance
        clr.w   result.l
        rts

.open_slots:
        lea     slot_task.l,a1
        bsr.w   start_task
        bcc.b   .wait_slots
        rts
.wait_slots:
        move.b  #$ff,stop_script.l
        move.b  #$ff,wait_task.l
        rts

        ds.b    156
.list_slots:
        movea.l slot_table.l,a2
        clr.l   d2
        move.w  slot_limit.l,d2
        move.w  #26,d3
        move.w  #1,d4
        bra.w   build_list

.check_slot:
        move.w  selection.l,d0
        bsr.w   read_slot_entry
        move.w  slot_price.l,d0
        bsr.w   check_balance
        bcc.b   .locate
        move.w  #1,result.l
        rts
.locate:
        move.w  actor_index.l,d0
        lsl.w   #6,d0
        andi.l  #$ffff,d0
        addi.l  #actor_slots,d0
        movea.l d0,a1
        clr.w   d0
        move.b  slot_number.l,d0
        move.b  (a1,d0.w),d1
        cmpi.b  #$11,d1
        beq.b   .unavailable
        move.w  actor_index.l,d2
        btst    d2,allowed_actors.l
        beq.b   .unavailable
        cmpi.b  #0,d1
        beq.b   .empty
        cmp.b   item_id.l,d1
        beq.b   .same
        bcs.b   .status_two
.status_three:
        move.w  #3,result.l
        rts
.status_two:
        move.w  #2,result.l
        rts
.same:
        move.w  #5,result.l
        rts

; Actor 3 also checks the first occupied slot among all six.
.empty:
        cmpi.w  #3,actor_index.l
        bne.b   .install
        move.w  #5,d6
        movea.l a1,a2
.scan:
        cmpi.b  #0,(a2)
        beq.b   .next
        cmpi.b  #$11,(a2)
        beq.b   .next
        move.b  (a2),d3
        bra.b   .compare
.next:
        addq.l  #1,a2
        dbra    d6,.scan
        bra.b   .install
.compare:
        cmp.b   item_id.l,d3
        beq.b   .same
        bcs.b   .status_three
        bra.b   .status_two
.unavailable:
        move.w  #4,result.l
        rts
.install:
        move.b  item_id.l,(a1,d0.w)
        move.w  slot_price.l,d0
        bsr.w   adjust_balance
        bsr.w   refresh_balance
        clr.w   result.l
        rts

; Mode 7 replaces the first valid entry for actor 3.
.replace:
        move.w  selection.l,d0
        bsr.w   read_slot_entry
        move.w  actor_index.l,d0
        lsl.w   #6,d0
        andi.l  #$ffff,d0
        addi.l  #actor_slots,d0
        movea.l d0,a1
        cmpi.w  #3,actor_index.l
        beq.b   .find_old
.set_slot:
        clr.w   d0
        move.b  slot_number.l,d0
        bra.b   .install
.find_old:
        move.w  #5,d6
        movea.l a1,a2
.test_old:
        cmpi.b  #0,(a2)
        beq.b   .skip
        cmpi.b  #$11,(a2)
        beq.b   .skip
        move.b  #0,(a2)
        bra.b   .set_slot
.skip:
        addq.l  #1,a2
        dbra    d6,.test_old
        rts
