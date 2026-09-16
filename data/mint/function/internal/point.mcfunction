$scoreboard players set #point_mode mint_dbg $(mode)

# internal/bounds/legacy_point
execute if score #point_mode mint_dbg matches 0 run scoreboard players add #legacy mint_dbg 1
execute if score #point_mode mint_dbg matches 0 run execute store result score #x mint_dbg run data get entity @s Pos[0] 1
execute if score #point_mode mint_dbg matches 0 run execute store result score #z mint_dbg run data get entity @s Pos[2] 1
execute if score #point_mode mint_dbg matches 0 run scoreboard players operation #min_x mint_dbg < #x mint_dbg
execute if score #point_mode mint_dbg matches 0 run scoreboard players operation #max_x mint_dbg > #x mint_dbg
execute if score #point_mode mint_dbg matches 0 run scoreboard players operation #min_z mint_dbg < #z mint_dbg
execute if score #point_mode mint_dbg matches 0 run scoreboard players operation #max_z mint_dbg > #z mint_dbg
execute if score #point_mode mint_dbg matches 0 run return 0

# internal/bounds/footprint_point
execute if score #point_mode mint_dbg matches 1 run execute store result score #x mint_dbg run data get entity @s Pos[0] 1
execute if score #point_mode mint_dbg matches 1 run execute store result score #z mint_dbg run data get entity @s Pos[2] 1
execute if score #point_mode mint_dbg matches 1 run scoreboard players operation #min_x mint_dbg < #x mint_dbg
execute if score #point_mode mint_dbg matches 1 run scoreboard players operation #max_x mint_dbg > #x mint_dbg
execute if score #point_mode mint_dbg matches 1 run scoreboard players operation #min_z mint_dbg < #z mint_dbg
execute if score #point_mode mint_dbg matches 1 run scoreboard players operation #max_z mint_dbg > #z mint_dbg
execute if score #point_mode mint_dbg matches 1 run kill @s
execute if score #point_mode mint_dbg matches 1 run return 0

# internal/outline/corner_point
execute if score #point_mode mint_dbg matches 2 run execute store result score #px mint_ol run data get entity @s Pos[0] 1
execute if score #point_mode mint_dbg matches 2 run execute store result score #pz mint_ol run data get entity @s Pos[2] 1
execute if score #point_mode mint_dbg matches 2 run scoreboard players operation #pminx mint_ol < #px mint_ol
execute if score #point_mode mint_dbg matches 2 run scoreboard players operation #pmaxx mint_ol > #px mint_ol
execute if score #point_mode mint_dbg matches 2 run scoreboard players operation #pminz mint_ol < #pz mint_ol
execute if score #point_mode mint_dbg matches 2 run scoreboard players operation #pmaxz mint_ol > #pz mint_ol
execute if score #point_mode mint_dbg matches 2 run kill @s
execute if score #point_mode mint_dbg matches 2 run return 0

# internal/organic/sample_y
execute if score #point_mode mint_dbg matches 3 run execute store result score #height mint_org run data get entity @s Pos[1] 1
execute if score #point_mode mint_dbg matches 3 run scoreboard players operation #ground mint_org > #height mint_org
execute if score #point_mode mint_dbg matches 3 run kill @s
execute if score #point_mode mint_dbg matches 3 run return 0
