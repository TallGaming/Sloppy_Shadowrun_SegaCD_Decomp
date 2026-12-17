; Read both positions for the scene direction quantizer.
; Fall through to the matched direction quantizer.
; The next instruction belongs to the separately matched routine.

        org     $00ff3f42

load_scene_direction_points:
        move.w   $a(a0),d1
        move.w   $e(a0),d0
        move.w   $a(a1),d3
        move.w   $e(a1),d2
