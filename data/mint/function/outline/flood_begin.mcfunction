data modify storage mint:outline phase set value "flood"
data modify storage mint:outline queue set value [{x:0,z:0}]
data modify storage mint:outline outside.c0_0 set value 1b
tellraw @a[distance=..128] {"text":"Footprints merged. Finding the outer edge and filling enclosed holes...","color":"gray"}
