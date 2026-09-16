# Occupied quadrants: NW=1, NE=2, SE=4, SW=8. Exterior is the flood-filled map.
$execute unless data storage mint:outline outside.c$(xm)_$(zm) run scoreboard players add #mask mint_org 1
$execute unless data storage mint:outline outside.c$(x)_$(zm) run scoreboard players add #mask mint_org 2
$execute unless data storage mint:outline outside.c$(x)_$(z) run scoreboard players add #mask mint_org 4
$execute unless data storage mint:outline outside.c$(xm)_$(z) run scoreboard players add #mask mint_org 8
execute if score #mask mint_org matches 5 run scoreboard players add #pinches mint_org 1
execute if score #mask mint_org matches 10 run scoreboard players add #pinches mint_org 1
execute if score #mask mint_org matches 1 run scoreboard players add #convex mint_org 1
execute if score #mask mint_org matches 1 run function mint:internal/organic/corner {rotation:"none",dx:-2,dz:-2,lx:0,lz:0,hx:1,hz:1}
execute if score #mask mint_org matches 2 run scoreboard players add #convex mint_org 1
execute if score #mask mint_org matches 2 run function mint:internal/organic/corner {rotation:"clockwise_90",dx:1,dz:-2,lx:-1,lz:0,hx:0,hz:1}
execute if score #mask mint_org matches 4 run scoreboard players add #convex mint_org 1
execute if score #mask mint_org matches 4 run function mint:internal/organic/corner {rotation:"180",dx:1,dz:1,lx:-1,lz:-1,hx:0,hz:0}
execute if score #mask mint_org matches 8 run scoreboard players add #convex mint_org 1
execute if score #mask mint_org matches 8 run function mint:internal/organic/corner {rotation:"counterclockwise_90",dx:-2,dz:1,lx:0,lz:-1,hx:1,hz:0}
execute if score #mask mint_org matches 7 run scoreboard players add #concave mint_org 1
execute if score #mask mint_org matches 7 run function mint:internal/organic/corner {rotation:"clockwise_90",dx:1,dz:-2,lx:-1,lz:0,hx:0,hz:1}
execute if score #mask mint_org matches 11 run scoreboard players add #concave mint_org 1
execute if score #mask mint_org matches 11 run function mint:internal/organic/corner {rotation:"none",dx:-2,dz:-2,lx:0,lz:0,hx:1,hz:1}
execute if score #mask mint_org matches 13 run scoreboard players add #concave mint_org 1
execute if score #mask mint_org matches 13 run function mint:internal/organic/corner {rotation:"counterclockwise_90",dx:-2,dz:1,lx:0,lz:-1,hx:1,hz:0}
execute if score #mask mint_org matches 14 run scoreboard players add #concave mint_org 1
execute if score #mask mint_org matches 14 run function mint:internal/organic/corner {rotation:"180",dx:1,dz:1,lx:-1,lz:-1,hx:0,hz:0}
