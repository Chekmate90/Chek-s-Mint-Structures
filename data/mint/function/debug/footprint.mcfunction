# Two opposite block centers define the rotated X/Z rectangle.
# Marker baseline yaw is zero; local +X points east and local +Z south.
$execute positioned ^$(min_x) ^ ^$(min_z) summon minecraft:marker run function mint:debug/footprint_point
$execute positioned ^$(max_x) ^ ^$(max_z) summon minecraft:marker run function mint:debug/footprint_point
