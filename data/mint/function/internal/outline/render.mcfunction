execute store result storage mint:outline cell.x int 1 run scoreboard players get #rx mint_ol
scoreboard players operation #temp mint_ol = #rx mint_ol
scoreboard players remove #temp mint_ol 1
execute store result storage mint:outline cell.xm int 1 run scoreboard players get #temp mint_ol
scoreboard players add #temp mint_ol 2
execute store result storage mint:outline cell.xp int 1 run scoreboard players get #temp mint_ol
execute store result storage mint:outline cell.z int 1 run scoreboard players get #rz mint_ol
scoreboard players operation #temp mint_ol = #rz mint_ol
scoreboard players remove #temp mint_ol 1
execute store result storage mint:outline cell.zm int 1 run scoreboard players get #temp mint_ol
scoreboard players add #temp mint_ol 2
execute store result storage mint:outline cell.zp int 1 run scoreboard players get #temp mint_ol
function mint:internal/outline/render_cell with storage mint:outline cell
scoreboard players add #rz mint_ol 1
execute if score #rz mint_ol >= #nz mint_ol run scoreboard players add #rx mint_ol 1
execute if score #rz mint_ol >= #nz mint_ol run scoreboard players set #rz mint_ol 1
execute if score #rx mint_ol >= #nx mint_ol if data storage mint:organic {busy:1b,phase:"edges"} run return run function mint:internal/organic/status {mode:5}
execute if score #rx mint_ol >= #nx mint_ol run function mint:internal/outline/status {mode:3}
