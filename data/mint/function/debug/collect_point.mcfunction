execute store result score #x mint_dbg run data get entity @s Pos[0] 1
execute store result score #z mint_dbg run data get entity @s Pos[2] 1
scoreboard players operation #min_x mint_dbg < #x mint_dbg
scoreboard players operation #max_x mint_dbg > #x mint_dbg
scoreboard players operation #min_z mint_dbg < #z mint_dbg
scoreboard players operation #max_z mint_dbg > #z mint_dbg
