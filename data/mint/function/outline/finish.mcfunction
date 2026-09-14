data modify storage mint:outline busy set value 0b
data modify storage mint:outline phase set value "done"
tag @s remove mint_outline_controller
tellraw @a[distance=..192] [{"text":"Organic preview ready: ","color":"green"},{"score":{"name":"#edges","objective":"mint_ol"}},{"text":" green guide sections. No wall blocks were placed. Remove with /function mint:outline/clear."}]
execute if score #skipped mint_ol matches 1.. run tellraw @a[distance=..192] {"text":"Preview is incomplete: some edges were unloaded, failed to display, or exceeded the 512-display limit.","color":"red"}
