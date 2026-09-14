execute if score #pinches mint_org matches 1.. run scoreboard players set #failed mint_org 1
execute if score #planned mint_org matches 1025.. run scoreboard players set #failed mint_org 1
execute if score #failed mint_org matches 1.. run return run function mint:organic/plan_failed
execute unless data storage mint:organic queue[0] run return run function mint:organic/plan_failed
data modify storage mint:organic phase set value "build"
tellraw @a[distance=..192] [{"text":"Building organic wall: ","color":"yellow"},{"score":{"name":"#planned","objective":"mint_org"}},{"text":" pieces, including "},{"score":{"name":"#convex","objective":"mint_org"}},{"text":" outward and "},{"score":{"name":"#concave","objective":"mint_org"}},{"text":" inward corners. One piece per tick."}]
