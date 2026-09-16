schedule clear mint:internal/outline/tick
data modify storage mint:outline busy set value 0b
data modify storage mint:outline phase set value "cancelled"
execute in minecraft:overworld run kill @e[type=minecraft:block_display,tag=mint_outline_preview]
execute in minecraft:overworld run tag @e[type=minecraft:marker,tag=mint_outline_controller] remove mint_outline_controller
tellraw @s {"text":"Outline calculation cancelled and loaded green guides removed. Terrain and walls were not changed.","color":"yellow"}
