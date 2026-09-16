scoreboard players operation #px mint_org = #vx mint_org
scoreboard players operation #px mint_org *= #six mint_org
scoreboard players operation #px mint_org += #ox mint_ol
$scoreboard players set #offset mint_org $(dx)
scoreboard players operation #px mint_org += #offset mint_org
scoreboard players operation #pz mint_org = #vz mint_org
scoreboard players operation #pz mint_org *= #six mint_org
scoreboard players operation #pz mint_org += #oz mint_ol
$scoreboard players set #offset mint_org $(dz)
scoreboard players operation #pz mint_org += #offset mint_org
$data modify storage mint:organic item set value {template:"corner",rotation:"$(rotation)",lx:$(lx),lz:$(lz),hx:$(hx),hz:$(hz)}
function mint:internal/organic/plan_item
