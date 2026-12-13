; Start the primary record and apply the optional coordinate override.
; COM_23.P +$7D80. Indexed pointer at +$8838.

        org     $00ff7d80

task_callback              equ     $00ff7df6
allocate_task              equ     $00ff3064
initialize_fields          equ     $00ff4958
record_table               equ     $00ff81e0
override_x                 equ     $00ffc5ee
override_y                 equ     $00ffc5ef
refresh_grid               equ     $00ff5f2c
update_first_field         equ     $00ff6060
update_second_field        equ     $00ff6084
get_record_index           equ     $00ff6de4
record_index               equ     $00ffc3b8
finish_record_change       equ     $00ff5ef0
record_count               equ     $00ffc432
initialize_history         equ     $00ff80ca
update_animation           equ     $00ff335a

start_primary_descriptor_record_com23:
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
