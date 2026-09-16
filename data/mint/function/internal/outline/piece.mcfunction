scoreboard players set #pminx mint_ol 2147483647
scoreboard players set #pminz mint_ol 2147483647
scoreboard players set #pmaxx mint_ol -2147483648
scoreboard players set #pmaxz mint_ol -2147483648
scoreboard players set #corner_mode mint_dbg 1
execute at @s rotated ~ 0 run function mint:internal/corners with entity @s data.mint_footprint
scoreboard players remove #pminx mint_ol 12
scoreboard players operation #pminx mint_ol -= #ox mint_ol
scoreboard players operation #pminx mint_ol /= #six mint_ol
scoreboard players add #pmaxx mint_ol 12
scoreboard players operation #pmaxx mint_ol -= #ox mint_ol
scoreboard players operation #pmaxx mint_ol /= #six mint_ol
scoreboard players remove #pminz mint_ol 12
scoreboard players operation #pminz mint_ol -= #oz mint_ol
scoreboard players operation #pminz mint_ol /= #six mint_ol
scoreboard players add #pmaxz mint_ol 12
scoreboard players operation #pmaxz mint_ol -= #oz mint_ol
scoreboard players operation #pmaxz mint_ol /= #six mint_ol
scoreboard players operation #x0 mint_ol = #pminx mint_ol
scoreboard players operation #x1 mint_ol = #pmaxx mint_ol
scoreboard players operation #z0 mint_ol = #pminz mint_ol
scoreboard players operation #z1 mint_ol = #pmaxz mint_ol
execute store result storage mint:outline rect.x0 int 1 run scoreboard players get #x0 mint_ol
execute store result storage mint:outline rect.x1 int 1 run scoreboard players get #x1 mint_ol
execute store result storage mint:outline rect.z0 int 1 run scoreboard players get #z0 mint_ol
execute store result storage mint:outline rect.z1 int 1 run scoreboard players get #z1 mint_ol
data modify storage mint:outline rectangles append from storage mint:outline rect
scoreboard players operation #px mint_ol = #pminx mint_ol
scoreboard players operation #px mint_ol += #pmaxx mint_ol
scoreboard players operation #px mint_ol /= #two mint_ol
scoreboard players operation #pz mint_ol = #pminz mint_ol
scoreboard players operation #pz mint_ol += #pmaxz mint_ol
scoreboard players operation #pz mint_ol /= #two mint_ol
scoreboard players operation #x0 mint_ol = #px mint_ol
scoreboard players operation #x0 mint_ol < #cx mint_ol
scoreboard players operation #x1 mint_ol = #px mint_ol
scoreboard players operation #x1 mint_ol > #cx mint_ol
scoreboard players operation #z0 mint_ol = #pz mint_ol
scoreboard players remove #z0 mint_ol 1
scoreboard players operation #z1 mint_ol = #pz mint_ol
scoreboard players add #z1 mint_ol 1
execute store result storage mint:outline rect.x0 int 1 run scoreboard players get #x0 mint_ol
execute store result storage mint:outline rect.x1 int 1 run scoreboard players get #x1 mint_ol
execute store result storage mint:outline rect.z0 int 1 run scoreboard players get #z0 mint_ol
execute store result storage mint:outline rect.z1 int 1 run scoreboard players get #z1 mint_ol
data modify storage mint:outline rectangles append from storage mint:outline rect
scoreboard players operation #x0 mint_ol = #cx mint_ol
scoreboard players remove #x0 mint_ol 1
scoreboard players operation #x1 mint_ol = #cx mint_ol
scoreboard players add #x1 mint_ol 1
scoreboard players operation #z0 mint_ol = #pz mint_ol
scoreboard players operation #z0 mint_ol < #cz mint_ol
scoreboard players operation #z1 mint_ol = #pz mint_ol
scoreboard players operation #z1 mint_ol > #cz mint_ol
execute store result storage mint:outline rect.x0 int 1 run scoreboard players get #x0 mint_ol
execute store result storage mint:outline rect.x1 int 1 run scoreboard players get #x1 mint_ol
execute store result storage mint:outline rect.z0 int 1 run scoreboard players get #z0 mint_ol
execute store result storage mint:outline rect.z1 int 1 run scoreboard players get #z1 mint_ol
data modify storage mint:outline rectangles append from storage mint:outline rect
