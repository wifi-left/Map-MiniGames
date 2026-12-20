##
## 工坊大师：调试入口确保工坊定位 marker 存在
##
execute unless entity @e[tag=workshop.station] run function workshop/station/spawn_markers
