##
## 工坊大师：调试——修复全部 16 间工坊的受损铁砧
##
function workshop/station/ensure_markers
execute in minecraft:overworld as @e[tag=workshop.station] at @s run function workshop/station/repair_anvil
tellraw @s ["§a[工坊大师调试] 已修复全部工坊的铁砧。"]
