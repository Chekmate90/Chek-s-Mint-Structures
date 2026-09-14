scoreboard players set #old_height mint_org -2147483648
$execute if data storage mint:organic vertex_heights.v$(x)_$(z) store result score #old_height mint_org run data get storage mint:organic vertex_heights.v$(x)_$(z) 1
scoreboard players operation #old_height mint_org > #ground mint_org
$execute store result storage mint:organic vertex_heights.v$(x)_$(z) int 1 run scoreboard players get #old_height mint_org
