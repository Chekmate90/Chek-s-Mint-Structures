scoreboard players set #old_height mint_org -2147483648
$execute unless data storage mint:organic vertex_heights.v$(x)_$(z) run scoreboard players set #failed mint_org 1
$execute if data storage mint:organic vertex_heights.v$(x)_$(z) store result score #old_height mint_org run data get storage mint:organic vertex_heights.v$(x)_$(z) 1
scoreboard players operation #ground mint_org > #old_height mint_org
