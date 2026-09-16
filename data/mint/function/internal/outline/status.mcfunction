$scoreboard players set #status mint_ol $(mode)

# flood_begin
execute if score #status mint_ol matches 1 run data modify storage mint:outline phase set value "flood"
execute if score #status mint_ol matches 1 run data modify storage mint:outline queue set value [{x:0,z:0}]
execute if score #status mint_ol matches 1 run data modify storage mint:outline outside.c0_0 set value 1b
execute if score #status mint_ol matches 1 run tellraw @a[distance=..128] {"text":"Footprints merged. Finding the outer edge and filling enclosed holes...","color":"gray"}
execute if score #status mint_ol matches 1 run return 0

# render_begin
execute if score #status mint_ol matches 2 run data modify storage mint:outline phase set value "render"
execute if score #status mint_ol matches 2 run scoreboard players set #rx mint_ol 1
execute if score #status mint_ol matches 2 run scoreboard players set #rz mint_ol 1
execute if score #status mint_ol matches 2 run tellraw @a[distance=..128] {"text":"Drawing the green preview outline...","color":"gray"}
execute if score #status mint_ol matches 2 run return 0

# finish
execute if score #status mint_ol matches 3 run data modify storage mint:outline busy set value 0b
execute if score #status mint_ol matches 3 run data modify storage mint:outline phase set value "done"
execute if score #status mint_ol matches 3 run tag @s remove mint_outline_controller
execute if score #status mint_ol matches 3 run tellraw @a[distance=..192] [{"text":"Organic preview ready: ","color":"green"},{"score":{"name":"#edges","objective":"mint_ol"}},{"text":" green guide sections. No wall blocks were placed. Remove with /function mint:outline/clear."}]
execute if score #status mint_ol matches 3 run execute if score #skipped mint_ol matches 1.. run tellraw @a[distance=..192] {"text":"Preview is incomplete: some edges were unloaded, failed to display, or exceeded the 512-display limit.","color":"red"}
execute if score #status mint_ol matches 3 run return 0
