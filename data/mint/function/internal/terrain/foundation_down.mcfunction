# Leave solid terrain untouched; replace gaps and small vegetation below the wall.
execute unless block ~ ~ ~ #mint:foundation_replaceable run return 0
execute if score #depth mint_dbg matches 16.. run return run scoreboard players add #unsupported mint_dbg 1
setblock ~ ~ ~ minecraft:sandstone
scoreboard players add #depth mint_dbg 1
execute positioned ~ ~-1 ~ run function mint:internal/terrain/foundation_down
