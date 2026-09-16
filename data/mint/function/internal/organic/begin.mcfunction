execute unless score @s mint_ol = #generation mint_ol run return run tellraw @a[distance=..64] {"text":"The saved outline belongs to another village. Generate a preview here first.","color":"red"}
execute if entity @s[tag=mint_wall_done] run return run tellraw @a[distance=..64] {"text":"This village already has a completed wall. Use a fresh village.","color":"red"}
execute if entity @s[tag=mint_wall_failed] run return run tellraw @a[distance=..64] {"text":"This village has a partial failed build. Do not stack a new wall over it.","color":"red"}
execute unless data storage mint:organic initialized run scoreboard objectives add mint_org dummy
data modify storage mint:organic initialized set value 1b
data modify storage mint:organic queue set value []
data modify storage mint:organic vertex_heights set value {}
data modify storage mint:organic busy set value 1b
data modify storage mint:organic phase set value "edges"
scoreboard players set #failed mint_org 0
scoreboard players set #planned mint_org 0
scoreboard players set #built mint_org 0
scoreboard players set #convex mint_org 0
scoreboard players set #concave mint_org 0
scoreboard players set #pinches mint_org 0
scoreboard players set #unsupported mint_dbg 0
scoreboard players set #six mint_org 6
scoreboard players set #rx mint_ol 1
scoreboard players set #rz mint_ol 1
scoreboard players add #generation mint_org 1
scoreboard players operation @s mint_org = #generation mint_org
tag @s add mint_organic_controller
tellraw @a[distance=..128] {"text":"Preparing the approved outline: checking loaded terrain and sampling every wall footprint before placing blocks.","color":"yellow"}
schedule function mint:internal/organic/tick 1t replace
