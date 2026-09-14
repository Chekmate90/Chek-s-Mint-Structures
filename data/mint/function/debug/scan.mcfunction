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
execute as @e[type=minecraft:marker,tag=mint_village_piece,distance=..128] run function mint:debug/collect
tellraw @s [{"text":"Loaded markers: ","color":"yellow"},{"score":{"name":"#count","objective":"mint_dbg"}},{"text":" | X: "},{"score":{"name":"#min_x","objective":"mint_dbg"}},{"text":" to "},{"score":{"name":"#max_x","objective":"mint_dbg"}},{"text":" | Z: "},{"score":{"name":"#min_z","objective":"mint_dbg"}},{"text":" to "},{"score":{"name":"#max_z","objective":"mint_dbg"}}]
tellraw @s [{"text":"Footprints: ","color":"aqua"},{"score":{"name":"#footprints","objective":"mint_dbg"}},{"text":" | Point-only/unsupported: "},{"score":{"name":"#legacy","objective":"mint_dbg"}}]
tellraw @s {"text":"Bounds include full template X/Z sizes for upgraded markers. Loaded pieces within 128 blocks only; padding is added by the builder.","color":"gray"}
