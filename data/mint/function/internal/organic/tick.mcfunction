execute unless data storage mint:organic {busy:1b} run return 0
execute as @e[type=minecraft:marker,tag=mint_organic_controller] if score @s mint_org = #generation mint_org at @s run function mint:internal/organic/batch
execute if data storage mint:organic {busy:1b} run schedule function mint:internal/organic/tick 1t replace
