; Select the opposing record for the grid tile routine.
; Fall through to the matched record tile setup.
; The next instruction belongs to the separately matched routine.

        org     $00ff5c5c

second_actor               equ     $0021abde

select_opposing_grid_tile:
        movea.l  second_actor.l,a1
