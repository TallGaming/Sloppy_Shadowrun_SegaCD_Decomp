; Start a scene-view update task and mark it pending.
; COM_23.P [0x5C30,0x5C48), called by the mapped scene-record
; continuation task. Pass its local descriptor to the existing setup
; helper. On carry clear, write one to the scene-update flag. The helper
; and descriptor remain separate; their effects and bounds are unproven.

        org     $00ff5c30

scene_task_descriptor   equ     $00ff5c48
existing_task_setup     equ     $00ff3064
scene_update_pending    equ     $00ffc2fe

begin_scene_view_update_com23:
        lea.l   scene_task_descriptor.l,a1
        bsr.w   existing_task_setup
        bcc.b   .mark_pending
        rts

.mark_pending:
        move.w  #1,scene_update_pending.l
        rts

begin_scene_view_update_com23_end:
        ifne    begin_scene_view_update_com23_end-begin_scene_view_update_com23-$18
        fail    "scene view task setup size changed"
        endif
