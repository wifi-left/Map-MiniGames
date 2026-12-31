##
## 节日游戏：春节·红包雨 每 tick 逻辑（只做拾取；补充由 second 每秒处理）
##
execute in minecraft:overworld as @e[type=item,tag=festival.drop] at @s run function minecraft:festival/redpacket/check
