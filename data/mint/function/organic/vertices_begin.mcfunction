data modify storage mint:organic phase set value "vertices"
scoreboard players set #vx mint_org 1
scoreboard players set #vz mint_org 1
tellraw @a[distance=..128] {"text":"Wall heights sampled. Preparing inward and outward corners...","color":"gray"}
