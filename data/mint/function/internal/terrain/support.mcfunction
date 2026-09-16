execute store result storage mint:enclosure support.x int 1 run scoreboard players get #support_x mint_dbg
execute store result storage mint:enclosure support.z int 1 run scoreboard players get #support_z mint_dbg
function mint:internal/terrain/support_column with storage mint:enclosure support
scoreboard players add #support_z mint_dbg 1
execute if score #support_z mint_dbg > #support_max_z mint_dbg run scoreboard players add #support_x mint_dbg 1
execute if score #support_z mint_dbg > #support_max_z mint_dbg run scoreboard players operation #support_z mint_dbg = #support_min_z mint_dbg
execute if score #support_x mint_dbg <= #support_max_x mint_dbg run function mint:internal/terrain/support
