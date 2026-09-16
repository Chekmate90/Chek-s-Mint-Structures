execute unless data storage mint:organic item{template:"corner"} if score #planned mint_org matches 1024.. run return run scoreboard players set #failed mint_org 1
execute store result storage mint:organic item.x int 1 run scoreboard players get #px mint_org
execute store result storage mint:organic item.z int 1 run scoreboard players get #pz mint_org
scoreboard players set #ground mint_org -2147483648
scoreboard players set #sample_fail mint_org 0
function mint:internal/organic/sample_footprint with storage mint:organic item
execute if score #sample_fail mint_org matches 1.. run return run scoreboard players set #failed mint_org 1
execute if data storage mint:organic item{template:"corner"} run function mint:internal/organic/corner_height with storage mint:organic vertex
execute store result storage mint:organic item.y int 1 run scoreboard players get #ground mint_org
data modify storage mint:organic queue append from storage mint:organic item
scoreboard players add #planned mint_org 1
