; The actor menu task edits choices, equipment slots and two pools of attribute points.
; COM_32.P +$67F0

        org     $00ff67f0

display_flags           equ     $ffc3e1
editor_active           equ     $ffcfab
view_state              equ     $ffc49c
view_offset             equ     $ffc44c
saved_state             equ     $ffcec2
saved_offset            equ     $ffcec6
transfer_source         equ     $ffc36e
transfer_target         equ     $ffc372
transfer_count          equ     $ffc376
requests                equ     $ffc352
choice_active           equ     $ffcf84
choice_count            equ     $ffcf85
first_pool              equ     $ffcf86
second_pool             equ     $ffcf87
attributes              equ     $ffcf88
selection               equ     $ffced4
selected_actor          equ     $21abd4
buttons                 equ     $ffc3f9
queue_word              equ     $ff2f94
restore_layer           equ     $ff3474
layer_0                 equ     $ffcf64
saved_layer_0           equ     $ffcf74
layer_1                 equ     $ffcf68
saved_layer_1           equ     $ffcf78
layer_2                 equ     $ffcf6c
saved_layer_2           equ     $ffcf7c
layer_3                 equ     $ffcf70
saved_layer_3           equ     $ffcf80
field_6f                equ     $ffcf86
field_70                equ     $ffcf87
field_71                equ     $ffcf88
field_72                equ     $ffcf89
field_73                equ     $ffcf8a
field_74                equ     $ffcf8b
field_75                equ     $ffcf8c
restore_scene           equ     $ffa5ae
class_two_value         equ     $ffa6c2
yield_task              equ     $ff3cea
load_tiles              equ     $ff3fd0
refresh_scene           equ     $ff4da0
release_task            equ     $ff3ca8
panel_mode              equ     $ff6786
panel_position          equ     $ff678a
class_table             equ     $ff6ebe
draw_attributes         equ     $ff6eca
show_selection          equ     $ff7052
hide_selection          equ     $ff7058
open_editor             equ     $ff7066
setup_editor            equ     $ff70da
read_actor_fields       equ     $ff70ee
publish_category        equ     $ff7324
apply_option            equ     $ff7334
exchange_slot           equ     $ff737e
collect_actions         equ     $ff73b2
collect_categories      equ     $ff7406
collect_slots           equ     $ff746e
choose_option           equ     $ff74b2
list_actions            equ     $ff7546
list_categories         equ     $ff754e
list_slots              equ     $ff7556
three_choices           equ     $ff755e
count_choices           equ     $ff7574
two_choices             equ     $ff759c
one_choice              equ     $ff75b2
navigate                equ     $ff75c6
queue_first_word        equ     $ff7642
prepare_resources       equ     $ff7664
prepare_menu            equ     $ff7680
close_menu              equ     $ff7696
open_actions            equ     $ff769e
close_actions           equ     $ff76a6
show_two_choices        equ     $ff76ae
show_one_choice         equ     $ff76b6
clear_choice            equ     $ff76be
open_summary            equ     $ff76c6
close_summary           equ     $ff76ce
show_slot               equ     $ff76d6
clear_slot              equ     $ff76de
open_values             equ     $ff76e6
close_values            equ     $ff76ee
open_panel              equ     $ff76f6
close_panel             equ     $ff76fe
open_details            equ     $ff7706
close_details           equ     $ff770e
prepare_category        equ     $ff778e
draw_summary            equ     $ff77be
draw_choices            equ     $ff782e
draw_panel              equ     $ff79dc
draw_values             equ     $ff7a0e
draw_details            equ     $ff7a8a
navigation_three        equ     $ff7bac
navigation_one          equ     $ff7bb4
navigation_two          equ     $ff7bbc

com_32_edit_actor_attributes_67f0:
; Save the scene and load the editor resources across task yields.
        andi.b  #$bf,display_flags.l
        move.b  #$ff,editor_active.l
        bsr.w   yield_task
        move.l  view_state.l,saved_state.l
        move.l  view_offset.l,saved_offset.l
        clr.l   view_state.l
        clr.l   view_offset.l
        move.l  layer_0.l,saved_layer_0.l
        move.l  layer_1.l,saved_layer_1.l
        move.l  layer_2.l,saved_layer_2.l
        move.l  layer_3.l,saved_layer_3.l
        move.w  #$8c00,d0
        bsr.w   queue_word
        bsr.w   yield_task
        move.l  #$4e000,transfer_source.l
        move.l  #$87000,transfer_target.l
        move.w  #$2fff,transfer_count.l
        bset    #3,requests.l
        bsr.w   yield_task
        lea     $207000.l,a1
        move.w  #0,d0
        move.w  #$25e0,d1
        bsr.w   load_tiles
        bsr.w   yield_task
        bsr.w   setup_editor
        bsr.w   yield_task
        lea     $204400.l,a1
        move.w  #$5000,d0
        move.w  #$1000,d1
        bsr.w   load_tiles
        bsr.w   yield_task
        lea     $206400.l,a1
        move.w  #$7000,d0
        move.w  #$1000,d1
        bsr.w   load_tiles
        bsr.w   yield_task
        move.w  #0,d0
        bsr.w   queue_word
        bsr.w   prepare_resources
        bsr.w   yield_task
        bsr.w   read_actor_fields
        bsr.w   three_choices
        bsr.w   queue_first_word
        move.b  #$ff,choice_active.l
        bsr.w   open_editor
        ori.b   #$40,display_flags.l
        bra.w   .read_main

.main:
        bsr.w   three_choices
        bsr.w   queue_first_word
.read_main:
        bsr.w   yield_task
        bsr.w   navigate
        cmpi.w  #$ffff,selection.l
        beq.b   .leave
        move.w  selection.l,$48(a0)
        cmpi.w  #0,selection.l
        beq.w   .menu
        cmpi.w  #1,selection.l
        beq.w   .details
        cmpi.w  #2,selection.l
        beq.w   .attributes

; Restore the four layers and release the parent record's wait flag.
.leave:
        andi.b  #$bf,display_flags.l
        clr.b   choice_active.l
        clr.b   editor_active.l
        bsr.w   yield_task
        lea     $220000.l,a1
        move.w  #0,d0
        move.w  #$2000,d1
        bsr.w   load_tiles
        lea     $21b000.l,a1
        move.w  #$4000,d0
        move.w  #$800,d1
        bsr.w   load_tiles
        move.w  #4,d0
        bsr.w   queue_word
        bsr.w   refresh_scene
        bsr.w   yield_task
        move.l  saved_state.l,view_state.l
        move.l  saved_offset.l,view_offset.l
        bsr.w   restore_scene
        move.w  #$8b00,d0
        bsr.w   queue_word
        bsr.w   yield_task
        lea     $200200.l,a1
        move.w  #$6b00,d0
        move.w  #$1680,d1
        bsr.w   load_tiles
        bsr.w   yield_task
        movea.l saved_layer_0.l,a2
        move.b  #0,d0
        bsr.w   restore_layer
        movea.l saved_layer_1.l,a2
        move.b  #1,d0
        bsr.w   restore_layer
        movea.l saved_layer_2.l,a2
        move.b  #2,d0
        bsr.w   restore_layer
        movea.l saved_layer_3.l,a2
        move.b  #3,d0
        bsr.w   restore_layer
        bsr.w   yield_task
        ori.b   #$40,display_flags.l
        bsr.w   yield_task
        movea.l $30(a0),a1
        clr.b   $2c(a1)
        bra.w   release_task

.menu:
        bsr.w   count_choices
        bsr.w   prepare_menu
        bsr.w   queue_first_word
        bsr.w   yield_task
        bsr.w   navigate
        cmpi.w  #$ffff,selection.l
        beq.b   .cancel
        move.w  selection.l,$4a(a0)
        cmpi.w  #0,selection.l
        beq.w   .actions
        cmpi.w  #1,selection.l
        beq.w   .summary
        cmpi.w  #2,selection.l
        beq.w   .panel
        cmpi.w  #3,selection.l
        beq.w   .values
.cancel:
        bsr.w   yield_task
        bsr.w   close_menu
        bsr.w   yield_task
        bra.w   .main

; Class and option count determine which action lists are available.
.actions:
        clr.w   $2c(a0)
        bsr.w   close_menu
        bsr.w   yield_task
        bsr.w   open_actions
        bsr.w   yield_task
        clr.w   panel_mode.l
        movea.l selected_actor.l,a1
        move.b  $5a(a1),d0
        bsr.w   draw_choices
        bsr.w   yield_task
.check_class:
        movea.l selected_actor.l,a1
        cmpi.b  #4,$44(a1)
        bcc.w   .wait_actions
        cmpi.b  #4,choice_count.l
        bcc.b   .two
        bsr.w   show_one_choice
        bsr.w   yield_task
        clr.w   selection.l
        move.w  #$3a,$28(a0)
        move.w  #1,$2a(a0)
        bra.b   .pick
.two:
        bsr.w   show_two_choices
        bsr.w   yield_task
        bsr.w   two_choices
.pick:
        bsr.w   queue_first_word
        bsr.w   yield_task
        bsr.w   navigate
        bsr.w   clear_choice
        bsr.w   yield_task
        cmpi.w  #$ffff,selection.l
        beq.b   .back
        move.w  selection.l,$4c(a0)
        cmpi.w  #0,selection.l
        beq.w   .choose_action
        cmpi.w  #1,selection.l
        beq.w   .category
.back:
        bsr.w   navigation_three
        bsr.w   close_actions
        bsr.w   yield_task
        bra.w   .menu
.wait_actions:
        bsr.w   yield_task
        btst    #4,buttons.l
        bne.b   .back
        rts

.choose_action:
        move.b  #1,$2c(a0)
        bsr.w   yield_task
        bsr.w   collect_actions
        bsr.w   list_actions
        bsr.w   yield_task
        bsr.w   choose_option
        cmpi.w  #$ffff,selection.l
        bne.b   .use_action
        bsr.w   navigation_three
.redraw_actions:
        clr.b   $2c(a0)
        movea.l selected_actor.l,a1
        move.b  $5a(a1),d0
        bsr.w   draw_choices
        bsr.w   yield_task
        bra.w   .check_class
.use_action:
        bsr.w   navigation_two
        bsr.w   apply_option
        bra.b   .redraw_actions

.category:
        bsr.w   yield_task
        bsr.w   collect_categories
        move.b  #1,$2d(a0)
        bsr.w   list_categories
        bsr.w   yield_task
        move.w  #2,panel_mode.l
        bsr.w   prepare_category
        bsr.w   choose_option
        cmpi.w  #$ffff,selection.l
        bne.b   .use_category
        bsr.w   navigation_three
.redraw_category:
        clr.b   $2d(a0)
        movea.l selected_actor.l,a1
        move.b  $5a(a1),d0
        bsr.w   draw_choices
        bsr.w   yield_task
        bra.w   .check_class
.use_category:
        bsr.w   navigation_two
        bsr.w   publish_category
        bra.b   .redraw_category

; Restrict slot exchange to actor classes below four.
.summary:
        bsr.w   close_menu
        bsr.w   yield_task
        bsr.w   open_summary
        bsr.w   yield_task
        move.w  #$8280,panel_position.l
        move.w  #1,panel_mode.l
        movea.l selected_actor.l,a1
        move.b  $5b(a1),d0
        bsr.w   draw_summary
.check_slots:
        movea.l selected_actor.l,a1
        cmpi.b  #4,$44(a1)
        bcc.w   .wait_summary
        bsr.w   show_slot
        bsr.w   one_choice
        bsr.w   queue_first_word
        bsr.w   yield_task
        bsr.w   navigate
        bsr.w   clear_slot
        cmpi.w  #$ffff,selection.l
        bne.b   .select_slot
.exit_summary:
        bsr.w   navigation_three
        bsr.w   close_summary
        bsr.w   yield_task
        bra.w   .menu
.wait_summary:
        bsr.w   yield_task
        btst    #4,buttons.l
        bne.b   .exit_summary
        rts
.select_slot:
        bsr.w   yield_task
        bsr.w   collect_slots
        move.b  #1,$2c(a0)
        bsr.w   list_slots
        bsr.w   yield_task
        bsr.w   choose_option
        cmpi.w  #$ffff,selection.l
        bne.b   .exchange
.redraw_slots:
        move.w  #$8280,panel_position.l
        clr.b   $2c(a0)
        movea.l selected_actor.l,a1
        move.b  $5b(a1),d0
        bsr.w   draw_summary
        bsr.w   yield_task
        bra.w   .check_slots
.exchange:
        bsr.w   exchange_slot
        bra.b   .redraw_slots

; Each read-only page uses bit 4 to return to its previous menu.
.values:
        bsr.w   close_menu
        bsr.w   yield_task
        bsr.w   open_values
        bsr.w   yield_task
        bsr.w   draw_values
        bsr.w   yield_task
        btst    #4,buttons.l
        bne.b   .exit_values
        rts
.exit_values:
        bsr.w   navigation_three
        bsr.w   close_values
        bsr.w   yield_task
        bra.w   .menu
.panel:
        bsr.w   close_menu
        bsr.w   yield_task
        bsr.w   open_panel
        bsr.w   yield_task
        movea.l selected_actor.l,a1
        move.b  $65(a1),d0
        bsr.w   draw_panel
        bsr.w   yield_task
        btst    #4,buttons.l
        bne.b   .exit_panel
        rts
.exit_panel:
        bsr.w   navigation_three
        bsr.w   close_panel
        bsr.w   yield_task
        bra.w   .menu
.details:
        bsr.w   open_details
        bsr.w   yield_task
        bsr.w   draw_details
        bsr.w   yield_task
        btst    #4,buttons.l
        bne.b   .exit_details
        rts
.exit_details:
        bsr.w   navigation_three
        bsr.w   close_details
        bsr.w   yield_task
        bra.w   .main

; Work on a copy of the two pools and five attributes.
.attributes:
        movea.l selected_actor.l,a1
        move.b  $6f(a1),field_6f.l
        move.b  $70(a1),field_70.l
        move.b  $71(a1),field_71.l
        move.b  $72(a1),field_72.l
        move.b  $73(a1),field_73.l
        move.b  $74(a1),field_74.l
        move.b  $75(a1),field_75.l
        clr.w   d1
        move.b  $44(a1),d1
        cmpi.b  #6,d1
        bcs.b   .valid_class
        clr.w   d1
.valid_class:
        lsl.w   #1,d1
        lea     class_table.l,a2
        clr.w   d0
        move.b  (a2,d1.w),d0
        clr.w   d2
        move.b  1(a2,d1.w),d2
        move.w  d2,$1c(a0)
        bsr.w   queue_word
        clr.w   selection.l
        bsr.w   show_selection
        bsr.w   yield_task
        bsr.w   yield_task
        bsr.w   draw_attributes
        bsr.w   yield_task
        move.b  buttons.l,d0
        btst    #4,d0
        bne.w   .commit
        btst    #6,d0
        bne.w   .commit
        btst    #0,d0
        bne.w   .previous
        btst    #1,d0
        bne.w   .next
        btst    #2,d0
        bne.w   .refund
        btst    #3,d0
        bne.w   .spend
        rts

.previous:
        bsr.w   hide_selection
        move.w  selection.l,d0
        subq.w  #1,d0
        bpl.b   .set_previous
        move.w  $1c(a0),d0
        subq.w  #1,d0
.set_previous:
        move.w  d0,selection.l
        bsr.w   show_selection
        bra.w   navigation_one
.next:
        bsr.w   hide_selection
        move.w  selection.l,d0
        addq.w  #1,d0
        cmp.w   $1c(a0),d0
        bcs.b   .set_next
        clr.w   d0
.set_next:
        move.w  d0,selection.l
        bsr.w   show_selection
        bra.w   navigation_one

.commit:
        movea.l selected_actor.l,a1
        move.b  field_6f.l,$6f(a1)
        move.b  field_70.l,$70(a1)
        move.b  field_71.l,$71(a1)
        move.b  field_72.l,$72(a1)
        move.b  field_73.l,$73(a1)
        move.b  field_74.l,$74(a1)
        move.b  field_75.l,$75(a1)
        cmpi.b  #2,$44(a1)
        bne.b   .finish
        move.b  $75(a1),class_two_value.l
.finish:
        bsr.w   navigation_two
        move.w  #$19,d0
        bsr.w   queue_word
        bsr.w   yield_task
        bra.w   .main

; Preserve the class table, panel and independent helpers in this gap.
        ds.b    282

; The first two rows use pool one. The other rows use pool two.
.refund:
        lea     attributes.l,a1
        move.w  selection.l,d0
        move.b  (a1,d0.w),d1
        bne.b   .decrease
        rts
.decrease:
        subq.b  #1,d1
        move.b  d1,(a1,d0.w)
        cmpi.w  #2,selection.l
        bcs.b   .return_first
        addq.b  #1,second_pool.l
        bra.b   .redraw
.return_first:
        addq.b  #1,first_pool.l
.redraw:
        bsr.w   draw_attributes
        bra.w   navigation_one

.spend:
        lea     attributes.l,a1
        move.w  selection.l,d0
        cmpi.w  #2,d0
        bcs.b   .first
        tst.b   second_pool.l
        bne.b   .take_second
        rts
.take_second:
        subq.b  #1,second_pool.l
        bra.b   .increase
.first:
        tst.b   first_pool.l
        bne.b   .take_first
        rts
.take_first:
        subq.b  #1,first_pool.l
.increase:
        addq.b  #1,(a1,d0.w)
        bsr.w   draw_attributes
        bra.w   navigation_one
