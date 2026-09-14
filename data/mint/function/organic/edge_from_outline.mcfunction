# The outline edge carries world coordinates and its inside-facing direction.
execute store result score #px mint_org run data get storage mint:outline edge.x 1
execute store result score #pz mint_org run data get storage mint:outline edge.z 1
execute if data storage mint:outline edge{side:"west"} run function mint:organic/edge_west
execute if data storage mint:outline edge{side:"east"} run function mint:organic/edge_east
execute if data storage mint:outline edge{side:"north"} run function mint:organic/edge_north
execute if data storage mint:outline edge{side:"south"} run function mint:organic/edge_south
