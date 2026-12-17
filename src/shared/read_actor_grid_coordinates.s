; Read the actor column and row for the grid cell lookup.
; Fall through to the matched cell address calculation.
; The next instruction belongs to the separately matched routine.

        org     $00ff4e80

read_actor_grid_coordinates:
        move.b   $42(a0),d0
        move.b   $43(a0),d1
