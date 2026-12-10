; Start the COM_68 scene-view task and mark the update pending.
; Pass its local descriptor to the existing setup helper. On carry
; clear, set the scene-update flag. The helper and descriptor remain
; outside this unit.

        org     $00ff4ff0

scene_task_descriptor   equ     $00ff5008
existing_task_setup     equ     $00ff3e1c
scene_update_pending    equ     $0021abac

com_68_begin_scene_view_task_4ff0:
        lea.l   scene_task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .mark_pending
        rts

.mark_pending:
        move.w  #1,scene_update_pending.l
        rts

com_68_begin_scene_view_task_4ff0_end:
        ifne    com_68_begin_scene_view_task_4ff0_end-com_68_begin_scene_view_task_4ff0-$18
        fail    "scene view task setup size changed"
        endif
