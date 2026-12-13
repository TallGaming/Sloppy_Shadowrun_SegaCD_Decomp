; Start the primary record. Apply the coordinate override unless X is $FF.
; COM_42.P +$823C. Indexed pointer at +$8D64.

        org     $00ff823c

task_callback              equ     $00ff82b2
allocate_task              equ     $00ff3608
initialize_fields          equ     $00ff4dfe
record_table               equ     $00ff86b0
override_x                 equ     $00ffc6ee
override_y                 equ     $00ffc6ef
refresh_grid               equ     $00ff639e
update_first_field         equ     $00ff64d2
update_second_field        equ     $00ff64f6
get_record_index           equ     $00ff7242
record_index               equ     $00ffc4b8
finish_record_change       equ     $00ff6362
record_count               equ     $00ffc532
initialize_history         equ     $00ff854a
update_animation           equ     $00ff38fc

start_primary_descriptor_record_com42:
        lea.l     task_callback.l,a1
        bsr.w     allocate_task
        movea.l   a1,a0
        bsr.w     initialize_fields
        move.w    #$a3c0,$6(a0)
        move.w    #$100,$22(a0)
        move.l    #record_table,$34(a0)
        move.b    #$a,$73(a0)
        move.b    #$a,$74(a0)
        cmpi.b    #$ff,override_x.l
        beq.b     publish_record
        move.b    override_x.l,$75(a0)
        move.b    override_y.l,$76(a0)

publish_record:
        bsr.w     refresh_grid
        bsr.w     update_first_field
        bsr.w     update_second_field
        movea.l   a0,a1
        ; Publish the new index before updating the active count.
        bsr.w     get_record_index
        move.w    d0,record_index.l
        bsr.w     finish_record_change
        addq.w    #$1,record_count.l
        bsr.w     initialize_history
        bsr.w     update_animation
        rts
