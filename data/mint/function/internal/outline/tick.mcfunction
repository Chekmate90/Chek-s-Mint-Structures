execute unless data storage mint:outline {busy:1b} run return 0
execute as @e[type=minecraft:marker,tag=mint_outline_controller] if score @s mint_ol = #generation mint_ol at @s run function mint:internal/outline/batch
execute if data storage mint:outline {busy:1b} run schedule function mint:internal/outline/tick 1t replace
