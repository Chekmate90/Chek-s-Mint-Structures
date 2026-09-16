execute if data storage mint:organic {busy:1b,phase:"edges"} run execute store result score #px mint_org run data get storage mint:outline edge.x 1
execute if data storage mint:organic {busy:1b,phase:"edges"} run execute store result score #pz mint_org run data get storage mint:outline edge.z 1
execute if data storage mint:organic {busy:1b,phase:"edges"} run execute if data storage mint:outline edge{side:"west"} run function mint:internal/organic/edge {rotation:"none",dx:0,dz:0,lx:0,lz:0,hx:1,hz:5,vx0:0,vz0:0,vx1:0,vz1:1}
execute if data storage mint:organic {busy:1b,phase:"edges"} run execute if data storage mint:outline edge{side:"east"} run function mint:internal/organic/edge {rotation:"180",dx:-1,dz:5,lx:-1,lz:-5,hx:0,hz:0,vx0:1,vz0:0,vx1:1,vz1:1}
execute if data storage mint:organic {busy:1b,phase:"edges"} run execute if data storage mint:outline edge{side:"north"} run function mint:internal/organic/edge {rotation:"counterclockwise_90",dx:0,dz:1,lx:0,lz:-1,hx:5,hz:0,vx0:0,vz0:0,vx1:1,vz1:0}
execute if data storage mint:organic {busy:1b,phase:"edges"} run execute if data storage mint:outline edge{side:"south"} run function mint:internal/organic/edge {rotation:"clockwise_90",dx:5,dz:-2,lx:-5,lz:0,hx:0,hz:1,vx0:0,vz0:1,vx1:1,vz1:1}
execute if data storage mint:organic {busy:1b,phase:"edges"} run return 0
execute if score #edges mint_ol matches 512.. run return run scoreboard players add #skipped mint_ol 1
$execute positioned $(x) 0 $(z) unless loaded ~ ~ ~ run return run scoreboard players add #skipped mint_ol 1
$execute positioned $(x) 0 $(z) positioned over motion_blocking_no_leaves positioned ~ ~1.5 ~ store success score #spawned mint_ol run summon minecraft:block_display ~ ~ ~ {Tags:["mint_outline_preview"],block_state:{Name:"minecraft:lime_concrete"},transformation:{translation:[0f,0f,0f],scale:[$(sx)f,0.15f,$(sz)f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15},view_range:4f}
execute if score #spawned mint_ol matches 1 run scoreboard players add #edges mint_ol 1
execute unless score #spawned mint_ol matches 1 run scoreboard players add #skipped mint_ol 1
