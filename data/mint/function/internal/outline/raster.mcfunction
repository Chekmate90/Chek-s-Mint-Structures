execute store result storage mint:outline cell.x int 1 run scoreboard players get #rx mint_ol
execute store result storage mint:outline cell.z int 1 run scoreboard players get #rz mint_ol
function mint:internal/outline/set_cell with storage mint:outline cell
scoreboard players add #rz mint_ol 1
execute if score #rz mint_ol > #rz1 mint_ol run scoreboard players add #rx mint_ol 1
execute if score #rz mint_ol > #rz1 mint_ol run scoreboard players operation #rz mint_ol = #rz0 mint_ol
execute if score #rx mint_ol > #rx1 mint_ol run function mint:internal/outline/next_rectangle
