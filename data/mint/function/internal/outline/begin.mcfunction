execute unless data storage mint:outline initialized run scoreboard objectives add mint_ol dummy
data modify storage mint:outline initialized set value 1b
scoreboard players set #six mint_ol 6
scoreboard players set #two mint_ol 2
scoreboard players operation #ox mint_ol = #min_x mint_dbg
scoreboard players remove #ox mint_ol 24
scoreboard players operation #oz mint_ol = #min_z mint_dbg
scoreboard players remove #oz mint_ol 24
scoreboard players operation #nx mint_ol = #max_x mint_dbg
scoreboard players operation #nx mint_ol -= #min_x mint_dbg
scoreboard players add #nx mint_ol 54
scoreboard players operation #nx mint_ol /= #six mint_ol
execute if score #nx mint_ol matches 65.. run return run tellraw @a[distance=..64] {"text":"Outline exceeds the 64-cell test limit. Nothing displayed.","color":"red"}
scoreboard players operation #nz mint_ol = #max_z mint_dbg
scoreboard players operation #nz mint_ol -= #min_z mint_dbg
scoreboard players add #nz mint_ol 54
scoreboard players operation #nz mint_ol /= #six mint_ol
execute if score #nz mint_ol matches 65.. run return run tellraw @a[distance=..64] {"text":"Outline exceeds the 64-cell test limit. Nothing displayed.","color":"red"}
kill @e[type=minecraft:block_display,tag=mint_outline_preview]
tag @e[type=minecraft:marker,tag=mint_outline_controller] remove mint_outline_controller
scoreboard players add #generation mint_ol 1
scoreboard players operation @s mint_ol = #generation mint_ol
tag @s add mint_outline_controller
execute store result score #cx mint_ol run data get entity @s Pos[0] 1
execute store result score #cz mint_ol run data get entity @s Pos[2] 1
scoreboard players operation #cx mint_ol -= #ox mint_ol
scoreboard players operation #cz mint_ol -= #oz mint_ol
scoreboard players operation #cx mint_ol /= #six mint_ol
scoreboard players operation #cz mint_ol /= #six mint_ol
data modify storage mint:outline rectangles set value []
data modify storage mint:outline solid set value {}
data modify storage mint:outline outside set value {}
data modify storage mint:outline queue set value []
execute as @e[type=minecraft:marker,tag=mint_village_piece,distance=..128] at @s run function mint:internal/outline/piece
scoreboard players set #edges mint_ol 0
scoreboard players set #skipped mint_ol 0
data modify storage mint:outline busy set value 1b
data modify storage mint:outline phase set value "raster"
function mint:internal/outline/next_rectangle
tellraw @a[distance=..128] {"text":"Calculating the organic outline in small batches. Stay near the village; no wall blocks will be placed.","color":"yellow"}
schedule function mint:internal/outline/tick 1t replace
