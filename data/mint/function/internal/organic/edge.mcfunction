$scoreboard players set #offset mint_org $(dx)
scoreboard players operation #px mint_org += #offset mint_org
$scoreboard players set #offset mint_org $(dz)
scoreboard players operation #pz mint_org += #offset mint_org
$data modify storage mint:organic item set value {template:"straight",rotation:"$(rotation)",lx:$(lx),lz:$(lz),hx:$(hx),hz:$(hz)}
function mint:internal/organic/plan_item
scoreboard players operation #vx mint_org = #rx mint_ol
$scoreboard players set #offset mint_org $(vx0)
scoreboard players operation #vx mint_org += #offset mint_org
scoreboard players operation #vz mint_org = #rz mint_ol
$scoreboard players set #offset mint_org $(vz0)
scoreboard players operation #vz mint_org += #offset mint_org
execute store result storage mint:organic vertex.x int 1 run scoreboard players get #vx mint_org
execute store result storage mint:organic vertex.z int 1 run scoreboard players get #vz mint_org
function mint:internal/organic/store_vertex_height with storage mint:organic vertex
scoreboard players operation #vx mint_org = #rx mint_ol
$scoreboard players set #offset mint_org $(vx1)
scoreboard players operation #vx mint_org += #offset mint_org
scoreboard players operation #vz mint_org = #rz mint_ol
$scoreboard players set #offset mint_org $(vz1)
scoreboard players operation #vz mint_org += #offset mint_org
execute store result storage mint:organic vertex.x int 1 run scoreboard players get #vx mint_org
execute store result storage mint:organic vertex.z int 1 run scoreboard players get #vz mint_org
function mint:internal/organic/store_vertex_height with storage mint:organic vertex
