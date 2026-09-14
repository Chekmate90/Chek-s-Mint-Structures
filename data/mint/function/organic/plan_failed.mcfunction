data modify storage mint:organic busy set value 0b
data modify storage mint:organic phase set value "plan_failed"
tag @s remove mint_organic_controller
tellraw @a[distance=..192] {"text":"Nothing placed: terrain was unloaded, a sample failed, or the plan exceeded its limit. Load the perimeter and retry.","color":"red"}
execute if score #pinches mint_org matches 1.. run tellraw @a[distance=..192] {"text":"The outline also has a diagonal pinch that needs widening before wall placement.","color":"red"}
