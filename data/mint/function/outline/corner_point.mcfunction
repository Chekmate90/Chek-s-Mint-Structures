execute store result score #px mint_ol run data get entity @s Pos[0] 1
execute store result score #pz mint_ol run data get entity @s Pos[2] 1
scoreboard players operation #pminx mint_ol < #px mint_ol
scoreboard players operation #pmaxx mint_ol > #px mint_ol
scoreboard players operation #pminz mint_ol < #pz mint_ol
scoreboard players operation #pmaxz mint_ol > #pz mint_ol
kill @s
