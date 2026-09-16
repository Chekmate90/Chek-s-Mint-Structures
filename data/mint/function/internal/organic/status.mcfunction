$scoreboard players set #status mint_org $(mode)

# ready
execute if score #status mint_org matches 1 run execute if score #pinches mint_org matches 1.. run scoreboard players set #failed mint_org 1
execute if score #status mint_org matches 1 run execute if score #planned mint_org matches 1025.. run scoreboard players set #failed mint_org 1
execute if score #status mint_org matches 1 run execute if score #failed mint_org matches 1.. run return run function mint:internal/organic/status {mode:2}
execute if score #status mint_org matches 1 run execute unless data storage mint:organic queue[0] run return run function mint:internal/organic/status {mode:2}
execute if score #status mint_org matches 1 run data modify storage mint:organic phase set value "build"
execute if score #status mint_org matches 1 run tellraw @a[distance=..192] [{"text":"Building organic wall: ","color":"yellow"},{"score":{"name":"#planned","objective":"mint_org"}},{"text":" pieces, including "},{"score":{"name":"#convex","objective":"mint_org"}},{"text":" outward and "},{"score":{"name":"#concave","objective":"mint_org"}},{"text":" inward corners. One piece per tick."}]
execute if score #status mint_org matches 1 run return 0

# plan_failed
execute if score #status mint_org matches 2 run data modify storage mint:organic busy set value 0b
execute if score #status mint_org matches 2 run data modify storage mint:organic phase set value "plan_failed"
execute if score #status mint_org matches 2 run tag @s remove mint_organic_controller
execute if score #status mint_org matches 2 run tellraw @a[distance=..192] {"text":"Nothing placed: terrain was unloaded, a sample failed, or the plan exceeded its limit. Load the perimeter and retry.","color":"red"}
execute if score #status mint_org matches 2 run execute if score #pinches mint_org matches 1.. run tellraw @a[distance=..192] {"text":"The outline also has a diagonal pinch that needs widening before wall placement.","color":"red"}
execute if score #status mint_org matches 2 run return 0

# build_failed
execute if score #status mint_org matches 3 run data modify storage mint:organic busy set value 0b
execute if score #status mint_org matches 3 run data modify storage mint:organic phase set value "failed"
execute if score #status mint_org matches 3 run tag @s remove mint_organic_controller
execute if score #status mint_org matches 3 run tag @s add mint_wall_failed
execute if score #status mint_org matches 3 run tellraw @a[distance=..192] {"text":"Organic build stopped on a placement failure. Earlier pieces remain; do not rebuild over them.","color":"red"}
execute if score #status mint_org matches 3 run return 0

# finish
execute if score #status mint_org matches 4 run data modify storage mint:organic busy set value 0b
execute if score #status mint_org matches 4 run data modify storage mint:organic phase set value "done"
execute if score #status mint_org matches 4 run tag @s remove mint_organic_controller
execute if score #status mint_org matches 4 run tag @s add mint_wall_done
execute if score #status mint_org matches 4 run kill @e[type=minecraft:block_display,tag=mint_outline_preview]
execute if score #status mint_org matches 4 run tellraw @a[distance=..192] [{"text":"Organic enclosure complete: ","color":"green"},{"score":{"name":"#built","objective":"mint_org"}},{"text":" wall and corner pieces. Inspect inward turns and slopes. This is a closed perimeter; no gate yet."}]
execute if score #status mint_org matches 4 run execute if score #unsupported mint_dbg matches 1.. run tellraw @a[distance=..192] {"text":"Some foundations reached the 16-block limit. Inspect steep drops for gaps.","color":"red"}
execute if score #status mint_org matches 4 run return 0

# vertices_begin
execute if score #status mint_org matches 5 run data modify storage mint:organic phase set value "vertices"
execute if score #status mint_org matches 5 run scoreboard players set #vx mint_org 1
execute if score #status mint_org matches 5 run scoreboard players set #vz mint_org 1
execute if score #status mint_org matches 5 run tellraw @a[distance=..128] {"text":"Wall heights sampled. Preparing inward and outward corners...","color":"gray"}
execute if score #status mint_org matches 5 run return 0
