##
## 工坊大师：向 marker 的 data.roster 追加分隔符与玩家名字（组成可直接 interpret 的文本组件列表）
## 结构形如 ["Alex","、","Bob"]，配合 nbt 组件 interpret:true 直接渲染为 Alex、Bob（不显示 SNBT 引号括号）
##
execute unless data storage minecraft:team_tmp probe.name run return 0
data modify entity @s data.roster append value "、"
data modify entity @s data.roster append from storage minecraft:team_tmp probe.name
execute store result score workshop.sync.msize board run data get entity @s data.msize
scoreboard players add workshop.sync.msize board 1
execute store result entity @s data.msize int 1 run scoreboard players get workshop.sync.msize board
