data modify storage mint:organic busy set value 0b
data modify storage mint:organic phase set value "failed"
tag @s remove mint_organic_controller
tag @s add mint_wall_failed
tellraw @a[distance=..192] {"text":"Organic build stopped on a placement failure. Earlier pieces remain; do not rebuild over them.","color":"red"}
