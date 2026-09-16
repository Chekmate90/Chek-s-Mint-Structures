execute unless data storage mint:outline queue[0] run return run function mint:internal/outline/status {mode:2}
execute store result score #fx mint_ol run data get storage mint:outline queue[0].x 1
execute store result score #fz mint_ol run data get storage mint:outline queue[0].z 1
data remove storage mint:outline queue[0]
scoreboard players operation #tx mint_ol = #fx mint_ol
scoreboard players operation #tz mint_ol = #fz mint_ol
scoreboard players add #tx mint_ol 1
function mint:internal/outline/visit
scoreboard players operation #tx mint_ol = #fx mint_ol
scoreboard players operation #tz mint_ol = #fz mint_ol
scoreboard players remove #tx mint_ol 1
function mint:internal/outline/visit
scoreboard players operation #tx mint_ol = #fx mint_ol
scoreboard players operation #tz mint_ol = #fz mint_ol
scoreboard players add #tz mint_ol 1
function mint:internal/outline/visit
scoreboard players operation #tx mint_ol = #fx mint_ol
scoreboard players operation #tz mint_ol = #fz mint_ol
scoreboard players remove #tz mint_ol 1
function mint:internal/outline/visit
