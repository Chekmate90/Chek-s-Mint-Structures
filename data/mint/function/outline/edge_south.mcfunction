scoreboard players operation #wx mint_ol = #rx mint_ol
scoreboard players operation #wx mint_ol *= #six mint_ol
scoreboard players operation #wx mint_ol += #ox mint_ol
scoreboard players operation #wz mint_ol = #rz mint_ol
scoreboard players operation #wz mint_ol *= #six mint_ol
scoreboard players operation #wz mint_ol += #oz mint_ol
scoreboard players add #wz mint_ol 6
data modify storage mint:outline edge set value {side:"south",sx:6.0d,sz:0.15d}
execute store result storage mint:outline edge.x int 1 run scoreboard players get #wx mint_ol
execute store result storage mint:outline edge.z int 1 run scoreboard players get #wz mint_ol
function mint:outline/display with storage mint:outline edge
