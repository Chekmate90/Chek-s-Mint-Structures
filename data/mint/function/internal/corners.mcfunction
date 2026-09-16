$execute if score #corner_mode mint_dbg matches 0 positioned ^$(min_x) ^ ^$(min_z) summon minecraft:marker run function mint:internal/point {mode:1}
$execute if score #corner_mode mint_dbg matches 0 positioned ^$(max_x) ^ ^$(max_z) summon minecraft:marker run function mint:internal/point {mode:1}
$execute if score #corner_mode mint_dbg matches 1 positioned ^$(min_x) ^ ^$(min_z) summon minecraft:marker run function mint:internal/point {mode:2}
$execute if score #corner_mode mint_dbg matches 1 positioned ^$(max_x) ^ ^$(max_z) summon minecraft:marker run function mint:internal/point {mode:2}
