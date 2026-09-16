$execute positioned $(x) $(y) $(z) unless loaded ~$(lx) ~ ~$(lz) run return 0
$execute positioned $(x) $(y) $(z) unless loaded ~$(hx) ~ ~$(lz) run return 0
$execute positioned $(x) $(y) $(z) unless loaded ~$(lx) ~ ~$(hz) run return 0
$execute positioned $(x) $(y) $(z) unless loaded ~$(hx) ~ ~$(hz) run return 0
$execute store success score #placed mint_dbg run place template minecraft:village/desert/walls/$(template) $(x) $(y) $(z) $(rotation)
execute if score #placed mint_dbg matches 0 run return 0
$scoreboard players set #support_x mint_dbg $(lx)
$scoreboard players set #support_z mint_dbg $(lz)
$scoreboard players set #support_min_z mint_dbg $(lz)
$scoreboard players set #support_max_x mint_dbg $(hx)
$scoreboard players set #support_max_z mint_dbg $(hz)
$execute positioned $(x) $(y) $(z) run function mint:internal/terrain/support
