# Initialize the debug objective once. No tick function is used.
execute unless data storage mint:debug initialized run scoreboard objectives add mint_dbg dummy
data modify storage mint:debug initialized set value 1b
scoreboard players set #count mint_dbg 0
scoreboard players set #footprints mint_dbg 0
scoreboard players set #legacy mint_dbg 0
scoreboard players set #quarter_turn mint_dbg 90000
scoreboard players set #min_x mint_dbg 2147483647
scoreboard players set #max_x mint_dbg -2147483648
scoreboard players set #min_z mint_dbg 2147483647
scoreboard players set #max_z mint_dbg -2147483648
# The caller positions this scan at the nearest center.
execute as @e[type=minecraft:marker,tag=mint_village_piece,distance=..128] run function mint:internal/bounds/collect
