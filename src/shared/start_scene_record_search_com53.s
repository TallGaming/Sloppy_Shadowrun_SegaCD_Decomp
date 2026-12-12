; COM_53.P +$8D86 | 3 mapped copies.
; Register the scene record and restore its saved fields. The callback
; finds the nearest active record and saves the next continuation.

        org     $00ff8d86

create_task              equ     $00ff3608
update_record            equ     $00ff38fc
restore_scene_fields     equ     $00ff4e5c
prepare_search           equ     $00ff6362
get_record_index         equ     $00ff7242
resume_scene             equ     $00ff8e30
nearest_active_record    equ     $00ff93b2
animation_sequence       equ     $00ff962a
search_origin            equ     $00ffc4b8
search_count             equ     $00ffc530

start_scene_record_search:
        lea.l   search_callback.l,a1
        bsr.w   create_task
        movea.l a1,a0
        bsr.w   restore_scene_fields
        move.w  #$2380,$6(a0)
        bra.w   search_callback

; Keep the intervening bytes in the original image.
        ds.b    60

search_callback:
        move.w  #$a3c0,$6(a0)
        move.w  #$100,$22(a0)
        move.l  #animation_sequence,$34(a0)
        move.b  #$a,$73(a0)
        move.b  #$a,$74(a0)
        movea.l a0,a1
        bsr.w   get_record_index
        move.w  d0,search_origin.l
        bsr.w   prepare_search
        bsr.w   nearest_active_record
        bsr.w   get_record_index
        move.b  d0,$7f(a0)
        addq.w  #$1,search_count.l
        clr.b   $7c(a0)
        bsr.w   update_record
        move.l  #resume_scene,$2(a0)
        rts
