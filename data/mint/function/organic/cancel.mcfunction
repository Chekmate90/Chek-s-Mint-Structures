schedule clear mint:internal/organic/tick
execute in minecraft:overworld as @e[type=minecraft:marker,tag=mint_organic_controller] if score @s mint_org = #generation mint_org if score #built mint_org matches 1.. run tag @s add mint_wall_failed
execute in minecraft:overworld run tag @e[type=minecraft:marker,tag=mint_organic_controller] remove mint_organic_controller
data modify storage mint:organic busy set value 0b
data modify storage mint:organic phase set value "cancelled"
tellraw @s {"text":"Organic build cancelled. Any already placed blocks remain.","color":"yellow"}
