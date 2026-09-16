execute if data storage mint:organic {busy:1b} run return run tellraw @s {"text":"Wait for the organic build to finish, or use /function mint:organic/cancel.","color":"yellow"}
execute unless dimension minecraft:overworld run return run tellraw @s {"text":"Use the outline preview in the Overworld.","color":"red"}
execute if data storage mint:outline {busy:1b} run return run tellraw @s {"text":"An outline is already calculating. Use mint:outline/clear to cancel.","color":"yellow"}
execute unless entity @e[type=minecraft:marker,tag=mint_village_center,distance=..64] run return run tellraw @s {"text":"No village center within 64 blocks.","color":"red"}
execute at @e[type=minecraft:marker,tag=mint_village_center,distance=..64,sort=nearest,limit=1] run function mint:internal/bounds/scan
execute if score #legacy mint_dbg matches 1.. run return run tellraw @s {"text":"Footprint data is missing. Use a fresh village with the updated templates.","color":"red"}
execute if score #count mint_dbg matches ..1 run return run tellraw @s {"text":"Not enough marked pieces for an outline.","color":"red"}
execute as @e[type=minecraft:marker,tag=mint_village_center,distance=..64,sort=nearest,limit=1] at @s run function mint:internal/outline/begin
