; Select the alternate object table and enter the resource queue.
; SRUN_A.P [$5c1c,$5c26)  |  10 bytes  |  entry evidence +$5bde

        org      $00ff5c1c

alternate_object_table         equ     $00231880
queue_object_resource          equ     $00ff5c2c

select_alternate_object_table_sruna:
        ; The common path adds the object index at record offset $26 times $80.
        lea      alternate_object_table.l,a1
        bra.w    queue_object_resource
