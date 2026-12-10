; Initialize a scene record from its stream data.
; COM_23.P [0x49B4,0x4A04), 80 bytes in two overlays. Read the same
; ten-byte record header as the adjacent table-based initializer, including
; its two discarded reads. Copy 26 following words to record +$40, set
; bytes +$73 and +$74 to ten, and call three existing setup helpers.
; Record and stream bounds and helper effects remain unproven.

        org     $00ff49b4

existing_record_step_a  equ     $00ff5f2c
existing_record_step_b  equ     $00ff6060
existing_record_step_c  equ     $00ff6084

initialize_scene_record_from_stream_com23:
        move.b  (a2)+,$7a(a0)
        move.b  (a2)+,$75(a0)
        move.b  (a2)+,$76(a0)
        move.b  (a2)+,$08(a0)
        move.b  (a2)+,$30(a0)
        move.b  (a2)+,$3d(a0)
        move.b  (a2)+,$7b(a0)
        move.b  (a2)+,d0
        move.b  (a2)+,d0
        move.b  (a2)+,$79(a0)
        movea.l a0,a3
        adda.l  #$40,a3
        move.w  #$19,d0

.copy_words:
        move.w  (a2)+,(a3)+
        dbra    d0,.copy_words
        move.b  #$0a,$73(a0)
        move.b  #$0a,$74(a0)
        bsr.w   existing_record_step_a
        bsr.w   existing_record_step_b
        bsr.w   existing_record_step_c
        rts

initialize_scene_record_from_stream_com23_end:
        ifne    initialize_scene_record_from_stream_com23_end-initialize_scene_record_from_stream_com23-$50
        fail    "scene record stream setup size changed"
        endif
