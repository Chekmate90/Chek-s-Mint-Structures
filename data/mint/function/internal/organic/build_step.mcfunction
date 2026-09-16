scoreboard players set #placed mint_dbg 0
function mint:internal/terrain/place with storage mint:organic queue[0]
execute if score #placed mint_dbg matches 0 run return run function mint:internal/organic/status {mode:3}
scoreboard players add #built mint_org 1
data remove storage mint:organic queue[0]
execute unless data storage mint:organic queue[0] run function mint:internal/organic/status {mode:4}
