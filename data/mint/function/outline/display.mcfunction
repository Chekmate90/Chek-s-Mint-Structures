execute if data storage mint:organic {busy:1b,phase:"edges"} run return run function mint:organic/edge_from_outline
execute if score #edges mint_ol matches 512.. run return run scoreboard players add #skipped mint_ol 1
$execute positioned $(x) 0 $(z) unless loaded ~ ~ ~ run return run scoreboard players add #skipped mint_ol 1
$execute positioned $(x) 0 $(z) positioned over motion_blocking_no_leaves positioned ~ ~1.5 ~ store success score #spawned mint_ol run summon minecraft:block_display ~ ~ ~ {Tags:["mint_outline_preview"],block_state:{Name:"minecraft:lime_concrete"},transformation:{translation:[0f,0f,0f],scale:[$(sx)f,0.15f,$(sz)f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},brightness:{block:15,sky:15},view_range:4f}
execute if score #spawned mint_ol matches 1 run scoreboard players add #edges mint_ol 1
execute unless score #spawned mint_ol matches 1 run scoreboard players add #skipped mint_ol 1
