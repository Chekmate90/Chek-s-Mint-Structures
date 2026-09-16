scoreboard players operation #wx mint_org = #px mint_org
scoreboard players operation #wx mint_org += #sx mint_org
scoreboard players operation #wz mint_org = #pz mint_org
scoreboard players operation #wz mint_org += #sz mint_org
execute store result storage mint:organic sample.x int 1 run scoreboard players get #wx mint_org
execute store result storage mint:organic sample.z int 1 run scoreboard players get #wz mint_org
function mint:internal/organic/sample_column with storage mint:organic sample
scoreboard players add #sz mint_org 1
execute if score #sz mint_org > #sz1 mint_org run scoreboard players add #sx mint_org 1
execute if score #sz mint_org > #sz1 mint_org run scoreboard players operation #sz mint_org = #sz0 mint_org
execute if score #sx mint_org <= #sx1 mint_org run function mint:internal/organic/sample_loop
