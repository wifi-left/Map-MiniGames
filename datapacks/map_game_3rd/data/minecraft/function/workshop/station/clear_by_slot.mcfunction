##
## 工坊大师：清理指定 slot 的工坊（宏，参数 slot）
##
$execute in minecraft:overworld as @e[tag=workshop.station.s$(slot)] at @s run function workshop/station/clear_workstations
$execute in minecraft:overworld as @e[tag=workshop.station.s$(slot)] at @s run function workshop/station/clear_drops
$execute in minecraft:overworld as @e[tag=workshop.station.s$(slot)] at @s run function workshop/station/replenish
