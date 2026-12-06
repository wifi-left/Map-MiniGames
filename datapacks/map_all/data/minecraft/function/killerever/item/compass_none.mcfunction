##
## 密室杀手：雷达没有目标
##
title @s actionbar ["§7附近没有其他存活玩家"]
playsound block.anvil.land player @s ~ ~ ~ 1 1.4 0
tag @a remove killer.compass.target
tag @a remove killer.compass.self
