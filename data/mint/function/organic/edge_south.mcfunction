scoreboard players add #px mint_org 5
scoreboard players remove #pz mint_org 2
data modify storage mint:organic item set value {template:"straight",rotation:"clockwise_90",lx:-5,lz:0,hx:0,hz:1}
function mint:organic/plan_item
scoreboard players operation #vx mint_org = #rx mint_ol
scoreboard players operation #vz mint_org = #rz mint_ol
scoreboard players add #vz mint_org 1
function mint:organic/register_vertex
scoreboard players operation #vx mint_org = #rx mint_ol
scoreboard players operation #vz mint_org = #rz mint_ol
scoreboard players add #vx mint_org 1
scoreboard players add #vz mint_org 1
function mint:organic/register_vertex
