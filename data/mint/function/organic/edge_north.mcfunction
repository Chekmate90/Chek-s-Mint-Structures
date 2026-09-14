scoreboard players add #pz mint_org 1
data modify storage mint:organic item set value {template:"straight",rotation:"counterclockwise_90",lx:0,lz:-1,hx:5,hz:0}
function mint:organic/plan_item
scoreboard players operation #vx mint_org = #rx mint_ol
scoreboard players operation #vz mint_org = #rz mint_ol
function mint:organic/register_vertex
scoreboard players operation #vx mint_org = #rx mint_ol
scoreboard players operation #vz mint_org = #rz mint_ol
scoreboard players add #vx mint_org 1
function mint:organic/register_vertex
