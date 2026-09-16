execute store result storage mint:organic vertex.x int 1 run scoreboard players get #vx mint_org
scoreboard players operation #temp mint_org = #vx mint_org
scoreboard players remove #temp mint_org 1
execute store result storage mint:organic vertex.xm int 1 run scoreboard players get #temp mint_org
execute store result storage mint:organic vertex.z int 1 run scoreboard players get #vz mint_org
scoreboard players operation #temp mint_org = #vz mint_org
scoreboard players remove #temp mint_org 1
execute store result storage mint:organic vertex.zm int 1 run scoreboard players get #temp mint_org
scoreboard players set #mask mint_org 0
function mint:internal/organic/vertex_mask with storage mint:organic vertex
scoreboard players add #vz mint_org 1
execute if score #vz mint_org >= #nz mint_ol run scoreboard players add #vx mint_org 1
execute if score #vz mint_org >= #nz mint_ol run scoreboard players set #vz mint_org 1
execute if score #vx mint_org >= #nx mint_ol run function mint:internal/organic/status {mode:1}
