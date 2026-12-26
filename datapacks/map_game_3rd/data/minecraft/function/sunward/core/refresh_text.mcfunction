##
## 阳光守卫战：把当前核心血量写入核心 text_display 的文本（核心不自动刷新分数文本）
##
execute store result storage sunward:tmp core_name.hp int 1 run scoreboard players get sunward.core.hp state
execute store result storage sunward:tmp core_name.maxhp int 1 run scoreboard players get sunward.core.max state
execute in minecraft:overworld as @e[tag=sunward.core.txt] run function minecraft:sunward/macro/core_name with storage sunward:tmp core_name
