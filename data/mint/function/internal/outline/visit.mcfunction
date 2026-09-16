execute if score #tx mint_ol matches ..-1 run return 0
execute if score #tz mint_ol matches ..-1 run return 0
execute if score #tx mint_ol >= #nx mint_ol run return 0
execute if score #tz mint_ol >= #nz mint_ol run return 0
execute store result storage mint:outline cell.x int 1 run scoreboard players get #tx mint_ol
execute store result storage mint:outline cell.z int 1 run scoreboard players get #tz mint_ol
function mint:internal/outline/visit_cell with storage mint:outline cell
