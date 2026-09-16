scoreboard players add #count mint_dbg 1
execute unless data entity @s data.mint_footprint{version:1} run return run function mint:internal/point {mode:0}
# Natural jigsaw rotations are multiples of 90 degrees. Refuse unsupported rotations.
execute store result score #yaw mint_dbg run data get entity @s Rotation[0] 1000
scoreboard players operation #yaw mint_dbg %= #quarter_turn mint_dbg
execute unless score #yaw mint_dbg matches 0 run return run function mint:internal/point {mode:0}
scoreboard players add #footprints mint_dbg 1
scoreboard players set #corner_mode mint_dbg 0
execute at @s rotated ~ 0 run function mint:internal/corners with entity @s data.mint_footprint
