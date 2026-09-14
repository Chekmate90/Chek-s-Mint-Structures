$execute if data storage mint:outline solid.c$(x)_$(z) run return 0
$execute if data storage mint:outline outside.c$(x)_$(z) run return 0
$data modify storage mint:outline outside.c$(x)_$(z) set value 1b
data modify storage mint:outline queue append from storage mint:outline cell
