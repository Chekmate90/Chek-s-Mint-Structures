execute unless data storage mint:outline rectangles[0] run return run function mint:outline/flood_begin
execute store result score #rx mint_ol run data get storage mint:outline rectangles[0].x0 1
execute store result score #rz mint_ol run data get storage mint:outline rectangles[0].z0 1
execute store result score #rz0 mint_ol run data get storage mint:outline rectangles[0].z0 1
execute store result score #rx1 mint_ol run data get storage mint:outline rectangles[0].x1 1
execute store result score #rz1 mint_ol run data get storage mint:outline rectangles[0].z1 1
data remove storage mint:outline rectangles[0]
