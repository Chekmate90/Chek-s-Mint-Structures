# Run as a player near a village. This test only reads loaded markers.
execute unless entity @e[type=minecraft:marker,tag=mint_village_center,distance=..64] run tellraw @s {"text":"No village center marker within 64 blocks.","color":"red"}
execute at @e[type=minecraft:marker,tag=mint_village_center,distance=..64,sort=nearest,limit=1] run function mint:debug/scan
