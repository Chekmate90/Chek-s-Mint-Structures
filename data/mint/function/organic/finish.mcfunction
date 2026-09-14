data modify storage mint:organic busy set value 0b
data modify storage mint:organic phase set value "done"
tag @s remove mint_organic_controller
tag @s add mint_wall_done
kill @e[type=minecraft:block_display,tag=mint_outline_preview]
tellraw @a[distance=..192] [{"text":"Organic enclosure complete: ","color":"green"},{"score":{"name":"#built","objective":"mint_org"}},{"text":" wall and corner pieces. Inspect inward turns and slopes. This is a closed perimeter; no gate yet."}]
execute if score #unsupported mint_dbg matches 1.. run tellraw @a[distance=..192] {"text":"Some foundations reached the 16-block limit. Inspect steep drops for gaps.","color":"red"}
