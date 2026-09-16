execute unless dimension minecraft:overworld run return run tellraw @s {"text":"Run the organic builder in the Overworld.","color":"red"}
execute if data storage mint:organic {busy:1b} run return run tellraw @s {"text":"An organic wall is already being prepared or built.","color":"yellow"}
execute if data storage mint:outline {busy:1b} run return run tellraw @s {"text":"Wait for the outline preview to finish.","color":"yellow"}
execute unless data storage mint:outline {phase:"done"} run return run tellraw @s {"text":"First generate an outline with /function mint:outline/preview and wait for it to finish.","color":"red"}
execute if score #skipped mint_ol matches 1.. run return run tellraw @s {"text":"The preview was incomplete. Load the area and regenerate it before building.","color":"red"}
execute unless entity @e[type=minecraft:marker,tag=mint_village_center,distance=..64] run return run tellraw @s {"text":"Stand within 64 blocks of the previewed village center.","color":"red"}
execute as @e[type=minecraft:marker,tag=mint_village_center,distance=..64,sort=nearest,limit=1] at @s run function mint:internal/organic/begin
