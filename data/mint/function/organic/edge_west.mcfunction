data modify storage mint:organic item set value {template:"straight",rotation:"none",lx:0,lz:0,hx:1,hz:5}
function mint:organic/plan_item
scoreboard players operation #vx mint_org = #rx mint_ol
scoreboard players operation #vz mint_org = #rz mint_ol
function mint:organic/register_vertex
scoreboard players operation #vx mint_org = #rx mint_ol
scoreboard players operation #vz mint_org = #rz mint_ol
scoreboard players add #vz mint_org 1
function mint:organic/register_vertex
