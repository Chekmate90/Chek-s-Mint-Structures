execute store result storage mint:outline rect.x0 int 1 run scoreboard players get #x0 mint_ol
execute store result storage mint:outline rect.x1 int 1 run scoreboard players get #x1 mint_ol
execute store result storage mint:outline rect.z0 int 1 run scoreboard players get #z0 mint_ol
execute store result storage mint:outline rect.z1 int 1 run scoreboard players get #z1 mint_ol
data modify storage mint:outline rectangles append from storage mint:outline rect
