data modify storage mint:outline phase set value "render"
scoreboard players set #rx mint_ol 1
scoreboard players set #rz mint_ol 1
tellraw @a[distance=..128] {"text":"Drawing the green preview outline...","color":"gray"}
